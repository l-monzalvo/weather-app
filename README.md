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

#
# Create virtual env and activate it
#

python3 -m venv .venv
. .venv/bin/activate

pip3 install Flask
pip3 freeze > requirements.txt

pip3 install -Ur requirements.txt


http://132.196.99.142:8000/

ssh -i ./ssh/azure_vm_key lmonzalvo@132.196.99.142  


git remote -v

origin	git@gitlab.com:lmonzalvo-group/weather_app.git (fetch)
origin	git@gitlab.com:lmonzalvo-group/weather_app.git (push)

origin	git@192.168.100.83:lmonzalvo/weather-app.git (fetch)

git@192.168.100.83:lmonzalvo/weather-app.git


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


To use the access token from your Docker CLI client:
1. Run
    docker login -u lmonzalvo
    
2. At the password prompt, enter the personal access token.
    dckr_pat_3KqR59UDEsk3ji8UnD4r5fERJ5E


# activate venv first
python -c "from app import create_app; app=create_app(); print(app.url_map)"


```