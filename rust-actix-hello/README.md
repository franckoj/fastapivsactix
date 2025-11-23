# Rust Actix Web Hello World

A simple Rust API application using Actix Web with hello world endpoints.

## Features

- GET `/` - Root endpoint returning "Hello World!"
- GET `/hello?name=X` - Hello endpoint with optional name parameter
- POST `/hello` - Hello endpoint accepting JSON with name field
- GET `/health` - Health check endpoint

## Quick Start

1. Make sure you have Rust installed. If not, install it from [rustup.rs](https://rustup.rs/)

2. Run the application:
   ```bash
   cargo run
   ```

3. The API will be available at `http://0.0.0.0:8080`

## API Endpoints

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
  "service": "rust-actix-hello"
}
```

## Dependencies

- `actix-web` - Web framework
- `serde` - Serialization framework
- `serde_json` - JSON serialization

## Performance

Rust provides excellent performance and memory safety. This Actix Web application is designed to handle high concurrency with minimal resource usage.