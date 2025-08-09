
from fastapi import FastAPI

app = FastAPI(title="FastAPI + Poetry + GitHub Actions Starter")

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/items/{item_id}")
def read_item(item_id: int, q: str | None = None):
    return {"item_id": item_id, "q": q}
