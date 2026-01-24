```bash

Folder structure
=================

weather_app
|
├── src
|   |
|   ├── app
|   |   |
|   |   ├── static
|   |   |   |
|   |   |   └── css
|   |   |       |
|   |   |       └── styles.css
|   |   |
|   |   ├── templates
|   |   |   |
|   |   |   ├─ city_not_found.html
|   |   |   ├─ index.html
|   |   |   └─ weather.html
|   |   |
|   |   ├── __init__.py
|   |   ├── routes.py
|   |   └── services.py
|   |   
|   └── run.py
|       
├── .dockerignore
├── .env
├── .gitignore
├── .gitlab-ci.yml
├── Dockerfile
├── makefile
├── README.md
└── requirements.txt

http://132.196.99.142:8000/

ssh -i ./ssh/azure_vm_key lmonzalvo@132.196.99.142  


git remote -v

# Git
origin	git@lenovo-lms:/srv/git/python-webapps/weather-app.git

git remote add origin	git@lenovo-lms:/srv/git/python-webapps/weather-app.git

# Gitlab
origin	git@gitlab.com:lmonzalvo-group/weather_app.git (fetch)

git remote add origin	git@gitlab.com:lmonzalvo-group/weather_app.git

# Gitea:
git remote add origin	gitea@gitea.timeless.mx:lmonzalvo/weather-app.git

curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# Create a Service Principal
az ad sp create-for-rbac \
  --name gitea-ci-sp \
  --role Contributor \
  --scopes /subscriptions/dbf31078-ebb2-4d3e-a064-9c017f7701f4

{
  "appId": "61f393d3-95c4-4bad-8e09-5d238e704677",
  "displayName": "gitea-ci-sp",
  "password": "SD58Q~9WvYjfS0aYxPG0~6ylmUjGW3jFxFrrsaEl",
  "tenant": "bc4ee44a-38b5-462a-9269-1746d803f8e7"
}

# Query tenantID
Azure Portal -> Microsoft Entra ID ->

az account show --query tenantId -o tsv
az account tenant list -o table

# Variables protegidas (muy importante)
# Si marcas una variable como Protected:
# NO estará disponible en branches no protegidos

https://gitlab.com/-/user_settings/personal_access_tokens?page=1&state=active&sort=expires_asc




To use the access token from your Docker CLI client:
1. Run
    docker login -u lmonzalvo
    
2. At the password prompt, enter the personal access token.
    dckr_pat_3KqR59UDEsk3ji8UnD4r5fERJ5E


# activate venv first
python -c "from app import create_app; app=create_app(); print(app.url_map)"


```