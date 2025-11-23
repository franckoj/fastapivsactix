# Performance Benchmark Report: FastAPI vs Rust

## Executive Summary
This report compares the performance and resource efficiency of a simple "Hello World" application implemented in **Python (FastAPI)** and **Rust (Actix-Web)**.

**Key Findings:**
- **Performance:** Rust handled **1.5x - 1.6x more requests per second** than FastAPI.
- **Memory Efficiency:** Rust used **~7x less memory** (5MB vs 38MB).
- **CPU Efficiency:** Rust served more requests with lower peak CPU usage.

## Test Environment
- **Hardware**: Apple Silicon (M-series)
- **Docker**: Desktop for Mac
- **Benchmarking Tool**: Apache Bench (ab)
- **Concurrency**: 100 connections
- **Total Requests**: 1000 per test

## Resource Usage (Peak)

| Metric | FastAPI | Rust Actix | Difference |
| :--- | :--- | :--- | :--- |
| **Memory Usage (RAM)** | ~38 MB | **~5.4 MB** | Rust uses **85% less** RAM |
| **CPU Usage (Peak)** | ~182% (approx 2 cores) | **~96%** (approx 1 core) | Rust is more efficient |

## Performance Results

### 1. Root Endpoint (`GET /`)

| Metric | FastAPI | Rust Actix | Difference |
| :--- | :--- | :--- | :--- |
| **Requests per Second (RPS)** | 1,259.63 | **1,868.73** | Rust +48% |
| **Time per Request (mean)** | 79.39 ms | **53.51 ms** | Rust -33% |
| **Transfer Rate** | 185.75 KB/sec | **244.54 KB/sec** | Rust +32% |

### 2. Hello Endpoint (`GET /hello?name=benchmark`)

| Metric | FastAPI | Rust Actix | Difference |
| :--- | :--- | :--- | :--- |
| **Requests per Second (RPS)** | 1,408.29 | **2,086.79** | Rust +48% |
| **Time per Request (mean)** | 71.01 ms | **47.92 ms** | Rust -33% |
| **Transfer Rate** | 240.67 KB/sec | **321.99 KB/sec** | Rust +34% |

### 3. POST Endpoint (`POST /hello`)

| Metric | FastAPI | Rust Actix | Difference |
| :--- | :--- | :--- | :--- |
| **Requests per Second (RPS)** | 1,153.36 | **1,774.01** | Rust +54% |
| **Time per Request (mean)** | 86.70 ms | **56.37 ms** | Rust -35% |
| **Transfer Rate** | 197.11 KB/sec | **273.72 KB/sec** | Rust +39% |

## Analysis
- **Throughput**: Rust (Actix-Web) consistently served over 1,700 RPS, significantly outperforming FastAPI.
- **Resource Efficiency**: The most striking difference is in memory usage. The Rust container ran comfortably with just **5MB** of RAM, while the Python container required nearly **40MB**. This makes Rust ideal for high-density deployments (e.g., serverless or microservices).
- **CPU Utilization**: Rust achieved higher throughput while using significantly less CPU (peaking at ~1 core vs ~2 cores for Python), demonstrating its superior computational efficiency.

## Conclusion
**Rust with Actix-Web** is the superior choice for high-performance, resource-constrained environments. It delivers higher throughput with a fraction of the memory footprint. **FastAPI** remains a strong contender for developer productivity, but for raw speed and efficiency, Rust is the clear winner.
