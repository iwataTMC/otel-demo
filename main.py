from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()


from typing import Optional

class Item(BaseModel):
    name: str
    price: float
    is_offer: Optional[bool] = None


@app.get("/")
def read_root():
    return {"Hello": "World"}


from typing import Optional, Dict, Any

@app.get("/items/{item_id}")
def read_item(item_id: int, q: Optional[str] = None) -> Dict[str, Any]:
    return {"item_id": item_id, "q": q}


@app.put("/items/{item_id}")
def update_item(item_id: int, item: Item) -> Dict[str, Any]:
    return {"item_name": item.name, "item_id": item_id}