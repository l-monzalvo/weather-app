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


```