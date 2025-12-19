#from waitress import serve
import os
from dotenv import load_dotenv
import requests

#
# load environment variables from a .env file
#

load_dotenv()

def get_current_weather(city):

    print(f"\nCity:{city}")
    # Check for empty strings or string with only spaces
    if not bool(city.strip()):
        city = "Pachuca"

    request_url = f'http://api.openweathermap.org/data/2.5/weather?appid={os.getenv("API_KEY")}&q={city}&units=metric'
    print(request_url)
    weather_data = requests.get(request_url).json()

    print(weather_data,'\n')
    return weather_data

#weather_data = get_weather("General Escobedo")
#print(f'Name: {weather_data["name"]}')
      