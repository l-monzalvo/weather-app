from app.services import get_current_weather

def test_get_weather_city():
    result = get_current_weather("Pachuca")
    #print(result)
    assert result["name"] == "Pachuca" and result["cod"] == 200 
    
def test_get_weather_invalid_city():
    result = get_current_weather("invalid_city")
    #print(result)
    assert result["cod"] == "404"
    
    