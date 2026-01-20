def test_index_page(client):
    response = client.get("/")
    assert response.status_code == 200
    
    
def test_weather_city_page(client):
    response = client.get("/weather?city=pachuca")
    print(str(response))
#    assert response.get_data(as_text=True) == "Polo"
#    assert response.result["name"] == "Pachuca"
    assert response.status_code == 200
    
    
def test_health_page(client):
    response = client.get("/health")
    assert response.json == {"status": "ok"}
#    assert response.status_code == 200


def test_weather_city_not_found(client, monkeypatch):
    def mock_get_weather(city):
        return None

    monkeypatch.setattr("app.routes.get_weather", mock_get_weather)

    response = client.get("/weather/unknown")
    assert response.status_code == 404
