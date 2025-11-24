from robyn import Robyn

app = Robyn(__file__)

@app.get("/")
async def root(request):
    return {"message": "Hello World!"}

@app.get("/hello")
async def say_hello(request):
    name = request.query_params.get("name", "World")
    return {"message": f"Hello, {name}!", "status": "success"}

@app.post("/hello")
async def say_hello_post(request):
    body = request.json()
    name = body.get("name", "World") if body else "World"
    return {"message": f"Hello, {name}!", "status": "success"}

@app.get("/health")
async def health_check(request):
    return {"status": "healthy", "service": "robyn-hello"}

if __name__ == "__main__":
    app.start(host="0.0.0.0", port=8090)
