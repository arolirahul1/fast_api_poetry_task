
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_health():
    r = client.get("/health")
    assert r.status_code == 200
    assert r.json() == {"status": "ok"}

def test_items():
    r = client.get("/items/42", params={"q": "hello"})
    assert r.status_code == 200
    assert r.json() == {"item_id": 42, "q": "hello"}
