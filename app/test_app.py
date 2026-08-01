from app import app

def test_home_status_code():
    client = app.test_client()
    response = client.get("/")
    assert response.status_code == 200

def test_health_status_code():
    client = app.test_client()
    response = client.get("/health")
    assert response.status_code == 200
    assert response.get_json()["status"] == "healthy"

def test_tasks_returns_list():
    client = app.test_client()
    response = client.get("/tasks")
    assert response.status_code == 200
    assert isinstance(response.get_json(), list)