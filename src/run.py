from app import create_app

#
# Create an instance of Flask web app server
#

app = create_app()

#
# Start web app server
#

if __name__ == "__main__":
    app.jinja_env.auto_reload = True
    app.run(host="0.0.0.0", port=8000)

