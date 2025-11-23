# Python FastAPI Hello World

A simple FastAPI application with hello world endpoints.

## Features

- GET `/` - Root endpoint returning "Hello World!"
- GET `/hello?name=X` - Hello endpoint with optional name parameter
- POST `/hello` - Hello endpoint accepting JSON with name field
- GET `/health` - Health check endpoint

## Quick Start

1. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

2. Run the application:
   ```bash
   python main.py
   ```

3. Or run with uvicorn directly:
   ```bash
   uvicorn main:app --reload --host 0.0.0.0 --port 8000
   ```

## API Documentation

Once running, visit `http://localhost:8000/docs` for interactive API documentation (Swagger UI).

## Endpoints

### GET /

Returns a simple hello world message.

**Response:**
```json
{
  "message": "Hello World!"
}
```

### GET /hello?name={name}

Returns a personalized hello message.

**Query Parameters:**
- `name` (optional, default: "World")

**Response:**
```json
{
  "message": "Hello, {name}!",
  "status": "success"
}
```

### POST /hello

Returns a personalized hello message from JSON body.

**Request Body:**
```json
{
  "name": "string"
}
```

**Response:**
```json
{
  "message": "Hello, {name}!",
  "status": "success"
}
```

### GET /health

Health check endpoint for monitoring.

**Response:**
```json
{
  "status": "healthy",
  "service": "python-fastapi-hello"
}
```