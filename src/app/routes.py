from flask import Blueprint, render_template, request
from flask import render_template, current_app as app
from .services import get_current_weather
from flask import jsonify

bp = Blueprint("main", __name__)

#main = Blueprint("main", __name__)

@bp.route("/")
@bp.route('/index')
def index():
    return render_template('index.html')


@bp.route('/weather')
def get_weather():

    city = request.args.get('city')

    weather_data = get_current_weather(city)

    # City not found by API
    if not weather_data["cod"] == 200:
        return render_template('city_not_found.html')

    #
    # call weather.html page and submit variables
    #

    return render_template(
        "weather.html",
        title=weather_data["name"],
        status=weather_data["weather"][0]["description"].capitalize(),
        temp=f"{weather_data['main']['temp']:.1f}",
        feels_like=f"{weather_data['main']['feels_like']:.1f}"
    )

@bp.route('/health')
def health():
    return jsonify({"status": "ok"})

