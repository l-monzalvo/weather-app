#
# Move logic into the App Factory
#
# It’s the perfect place to initialize:
# Flask app
# Config
# Extensions
# Blueprints
# It tells Python that a directory is a package and controls how that package 
# is initialized. Marks a directory as a Python package.
#

'''
from flask import Flask

def create_app(test_config=None):
    app = Flask(__name__)
    
    if test_config:
        app.config.update(test_config)
        
    with app.app_context():
        from . import routes
        from . import services

    return app

'''

from flask import Flask

def create_app(test_config=None):
    app = Flask(__name__)

    if test_config:
        app.config.update(test_config)

    from .routes import bp
    app.register_blueprint(bp)

    return app
