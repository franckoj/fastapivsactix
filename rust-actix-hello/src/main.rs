use actix_web::{get, post, web, App, HttpResponse, HttpServer, Result};
use serde::{Deserialize, Serialize};
use std::io;

#[derive(Serialize, Deserialize)]
struct HelloRequest {
    name: Option<String>,
}

#[derive(Serialize)]
struct HelloResponse {
    message: String,
    status: String,
}

#[derive(Serialize)]
struct HealthResponse {
    status: String,
    service: String,
}

#[get("/")]
async fn root() -> HttpResponse {
    HttpResponse::Ok().json(serde_json::json!({
        "message": "Hello World!"
    }))
}

#[get("/hello")]
async fn say_hello(query: web::Query<std::collections::HashMap<String, String>>) -> HttpResponse {
    let name = query.get("name").map(|s| s.as_str()).unwrap_or("World");
    let response = HelloResponse {
        message: format!("Hello, {}!", name),
        status: "success".to_string(),
    };
    HttpResponse::Ok().json(response)
}

#[post("/hello")]
async fn say_hello_post(request: web::Json<HelloRequest>) -> HttpResponse {
    let name = request.name.as_deref().unwrap_or("World");
    let response = HelloResponse {
        message: format!("Hello, {}!", name),
        status: "success".to_string(),
    };
    HttpResponse::Ok().json(response)
}

#[get("/health")]
async fn health_check() -> HttpResponse {
    let response = HealthResponse {
        status: "healthy".to_string(),
        service: "rust-actix-hello".to_string(),
    };
    HttpResponse::Ok().json(response)
}

#[actix_web::main]
async fn main() -> io::Result<()> {
    println!("🚀 Rust Actix Hello World API starting on http://0.0.0.0:8080");
    
    HttpServer::new(|| {
        App::new()
            .service(root)
            .service(say_hello)
            .service(say_hello_post)
            .service(health_check)
    })
    .workers(8)  // Use 8 workers for multi-core performance
    .bind(("0.0.0.0", 8080))?
    .run()
    .await
}
