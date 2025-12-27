#
# Create virtual env and activate it
#

python3 -m venv .venv
. .venv/bin/activate

pip3 install Flask
pip3 freeze > requirements.txt

pip3 install -Ur requirements.txt


http://145.190.0.17:8000/
