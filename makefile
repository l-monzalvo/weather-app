VENV := .venv
PYTHON := $(VENV)/bin/python3
PIP := $(VENV)/bin/pip3

# Used by `test-api` target
TEST_HOST ?= localhost:5000

# Don't change
SRC_DIR := src

.PHONY: help lint lint-fix image push run deploy undeploy clean test-api .EXPORT_ALL_VARIABLES
.DEFAULT_GOAL := help

help:  ## 💬 This help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

all: clean venv req run ## 🏃 run all the targets 


image:  ## 🔨 Build container image from Dockerfile 
	docker build -t weather_app .


run-docker: # Execute docker image
	docker run -d -p 8000:8000 \
  		-e FLASK_APP=src/run.py \
  		-e FLASK_ENV=development \
  		weather_app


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
	$(VENV)/bin/flask --app src/run.py run --debug 

