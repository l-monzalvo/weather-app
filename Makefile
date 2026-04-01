include .env-repos
export
MAKEFILE_LIST = Makefile

VENV := .venv
PYTHON := $(VENV)/bin/python3
PYTEST := $(VENV)/bin/pytest
PIP := $(VENV)/bin/pip3

REGISTRY := docker.io
IMAGE_NAME := lmonzalvo/weather_app
IMAGE_VERSION  := latest

AZURE_RES_GROUP ?= weather-app-rg
AZURE_REGION ?= centralus
AZURE_SITE_NAME ?= weather-app-$(shell git rev-parse --short HEAD)

# Used by `test-api` target
TEST_HOST ?= localhost:5000

# Don't change
SRC_DIR := src

.DEFAULT_GOAL := help


help:  ## 💬 This help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'


all: venv pip run ## 🏃 run all the targets 


test: venv  ## 🎯 Tests for Flask app
	$(PYTEST) -v
	$(PYTEST) --cov


test-report: ## 🎯 Unit tests for Flask app (with report output)
	$(PYTEST) -v --html=test-report.html --self-contained-html
	$(PYTEST) -v --junitxml=test-report.xml


venv: ## 🔨 Set virtual env 
	@if [ -d $(VENV) ]; then \
		echo "Virtual env already exists!";  \
	else \
		echo "Creating virtual env ...";  \
		python3 -m venv $(VENV); \
	fi


pip: ## 🔨 install required libraries/modules
	@echo "[INFO] *** Runniing pip ..." && \
	$(PIP) install --upgrade pip && \
	if [ -f requirements.txt ]; then \
		echo "Installing from file ...";  \
		$(PIP) install -r requirements.txt; \
	else  \
 		$(PIP) install flask; \
		$(PIP) install dotenv; \
		$(PIP) install requests; \
		$(PIP) install pytest; \
		$(PIP) install pytest-cov; \
		$(PIP) install pytest-html; \
		$(PIP) freeze > requirements.txt; \
	fi;  \
	$(PIP) install -e .


clean:  ## 🧹 Clean up project
	rm -rf .venv test-report.* .coverage .pytest_cache
	@find . \
		\( -path "./.git" -o -path "./.venv" \) -prune \
  		-o -type d -name "__pycache__" -print -exec rm -rf {} +


run: ## 🏃run app   
#	$(PYTHON) src/run.py
	$(VENV)/bin/flask --app src/run.py run -p 8015 --debug 


image:  ## 🔨 Build container image from Dockerfile 
	docker build -t $(IMAGE_NAME):$(IMAGE_VERSION) .


image-ls: ## 📜 list image content
	docker run --rm -it $(IMAGE_NAME):$(IMAGE_VERSION) ls -la


image-run: ## 🏃 Execute docker image
	docker run -p 8015:8015 \
  		-e FLASK_APP=run.py \
  		-e FLASK_ENV=development \
  		$(IMAGE_NAME):$(IMAGE_VERSION)


image-push: ## Post image in docker hub
	docker login -u $$DOCKER_USER -p $${DUCKER_ADMIN_TOKEN} && \
	docker push $(IMAGE_NAME):$(IMAGE_VERSION)


image-push-gitea: ## Post image in gitea registry
	echo "$${GITEA_ACCESS_TOKEN}" | \
		docker login gitea.timeless.mx:3030 \
			-u $${GITEA_USER} --password-stdin


az-login: ## Login to Azure
	az login \
      --service-principal \
      -u "$${AZURE_CLIENT_ID}" \
      -p "$${AZURE_CLIENT_SECRET}" \
      --tenant "$${AZURE_TENANT_ID}"

az-deploy:  ## 🚀 Deploy web app to Azure  
	az group create --resource-group $(AZURE_RES_GROUP) --location $(AZURE_REGION) -o table
	az deployment group create --template-file deploy/webapp.bicep \
		--resource-group $(AZURE_RES_GROUP) \
		--parameters webappName=$(AZURE_SITE_NAME) \
		--parameters webappImage=$(REGISTRY)/$(IMAGE_NAME):$(IMAGE_VERSION) -o table 
	@echo "### 🚀 Web app deployed to https://$(AZURE_SITE_NAME).azurewebsites.net/"


az-undeploy:  ## 💀 Remove from Azure 
	@echo "### WARNING! Going to delete $(AZURE_RES_GROUP) 😲"
	az group delete -n $(AZURE_RES_GROUP) -o table --no-wait


health: ## 💚 health check
	@echo "Health:" && \
	curl http://localhost:8015/health && \
	echo ""


gl-token:	## ls GL TOKEN
	@curl --header "PRIVATE-TOKEN: $${GITLAB_TOKEN}" https://gitlab.com/api/v4/user


gl-defaul-branch: ## Make GitLab default branch
	@curl --request PUT --header "PRIVATE-TOKEN: $${GITLAB_TOKEN}" \
		"https://gitlab.com/api/v4/projects/77162197?default_branch=develop"


envar:	## test env var
	@echo "DOCKER_USER=$${DOCKER_USER}"
	@echo "MAKEFILE_LIST=$(MAKEFILE_LIST)"
	


