from typing import Optional

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(
    title="Hello World API",
    description="A simple FastAPI hello world application",
    version="1.0.0"
)

class HelloRequest(BaseModel):
    name: Optional[str] = None

class HelloResponse(BaseModel):
    message: str
    status: str = "success"

@app.get("/")
async def root():
    """Root endpoint"""
    return {"message": "Hello World!"}

@app.get("/hello")
async def say_hello(name: str = "World"):
    """Say hello to someone"""
    return HelloResponse(message=f"Hello, {name}!")

@app.post("/hello")
async def say_hello_post(request: HelloRequest):
    """Say hello via POST request"""
    name = request.name or "World"
    return HelloResponse(message=f"Hello, {name}!")

@app.get("/health")
async def health_check():
    """Health check endpoint"""
    return {"status": "healthy", "service": "python-fastapi-hello"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)