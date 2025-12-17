from dotenv import load_dotenv
from pprint import pprint
import requests
import os
import json

load_dotenv()

def get_current_weather(city="Omaha"):
    request_url = f'http://api.openweathermap.org/data/2.5/weather?appid={os.getenv("API_KEY")}&q={city}&units=metric'
    print(request_url)
    weather_data = requests.get(request_url).json()

    #wdata = weather_data.json()

    #print( json.dumps(wdata) )
    print(weather_data)
    return weather_data

if __name__ == "__main__":
    print("\n*** Get Current Weather Conditions ***\n")

    city = input("\nPlease enter a city name: ")

    # Check empty or blank strings 
    if not bool(city.strip()):
        city = "Mexico City"

    weather_data = get_current_weather(city)
    
    print("\n")
    pprint(weather_data)