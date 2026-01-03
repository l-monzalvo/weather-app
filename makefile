VENV := .venv
PYTHON := $(VENV)/bin/python3
PIP := $(VENV)/bin/pip3

IMAGE_NAME := lmonzalvo/weather_app
IMAGE_TAG  := latest

# Used by `test-api` target
TEST_HOST ?= localhost:5000

# Don't change
SRC_DIR := src

.DEFAULT_GOAL := help

help:  ## 💬 This help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

all: clean venv req run ## 🏃 run all the targets 

test: venv  ## 🎯 Unit tests for Flask app
	. .venv/bin/activate \
	&& pytest -v

test-report: venv  ## 🎯 Unit tests for Flask app (with report output)
	. .venv/bin/activate \
	&& pytest -v --junitxml=test-results.xml

venv: ## 🔧 Create virtual environment 
	python3 -m venv .venv

run-pip: ## 🔨 install required libraries/modules
	$(PIP) install Flask
	$(PIP) install dotenv
	$(PIP) install requests

req: ## 📜 Install requirements.txt
	$(PIP) install -r requirements.txt

clean:  ## 🧹 Clean up project
	rm -rf .venv
	rm -rf $(SRC_DIR)/app/__pycache__
	
run: ## 🏃run app   
#	$(PYTHON) src/run.py
	$(VENV)/bin/flask --app src/run.py run -p 8015 --debug 

image:  ## 🔨 Build container image from Dockerfile 
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) .

image-ls: ## 📜 list image content
	docker run --rm -it $(IMAGE_NAME):$(IMAGE_TAG) ls -la

run-docker: # Execute docker image
	docker run -p 8015:8015 \
  		-e FLASK_APP=run.py \
  		-e FLASK_ENV=development \
  		$(IMAGE_NAME):$(IMAGE_TAG)

#docker run --rm -it lmonzalvo/weather_app:latest find .
