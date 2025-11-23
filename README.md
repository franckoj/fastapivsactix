# FastAPI vs Rust Performance Benchmarking

This repository contains a comprehensive performance comparison between FastAPI (Python) and Rust (Actix-Web) implementations of a simple "Hello World" API.

## 🎯 Summary

**Winner: Rust (Actix-Web)**
- **37-94% faster** throughput across all concurrency levels
- **85% less memory** usage (~5MB vs ~38MB)
- **Better scaling** at extreme loads (2000+ concurrent connections)

## 📊 Key Results

### 100K Request Benchmark (8 workers)

| Concurrency | FastAPI RPS | Rust RPS | Rust Advantage |
|-------------|-------------|----------|----------------|
| 100         | 6,282       | **8,635**    | +37% |
| 500         | 5,869       | **7,375**    | +26% |
| 1000        | 4,644       | **5,845**    | +26% |
| 2000        | 2,804       | **5,430**    | +94% |

## 🏗️ Architecture

### FastAPI Application
- Python 3.11
- Uvicorn with 8 workers for multi-core utilization
- ~40MB memory footprint

### Rust Application
- Rust 1.91
- Actix-Web with 8 workers
- ~5-8MB memory footprint

## 📁 Project Structure

```
.
├── python-fastapi-hello/    # FastAPI implementation
│   ├── main.py
│   ├── requirements.txt
│   └── Dockerfile
├── rust-actix-hello/        # Rust Actix implementation
│   ├── src/main.rs
│   ├── Cargo.toml
│   └── Dockerfile
├── docker-compose.yml       # Orchestration
├── test-*.sh               # Benchmark scripts
└── reports/                # Performance reports
    ├── report.md           # Initial benchmark
    ├── multicore_report.md # Multi-core scaling
    └── 100k_benchmark_report.md # 100k request test
```

## 🚀 Running the Benchmarks

### Prerequisites
- Docker & Docker Compose
- Apache Bench (ab)

### Run Sequential Tests (Recommended)

```bash
# Test FastAPI (100k requests)
./test-fastapi-100k.sh > results_fastapi.txt

# Test Rust (100k requests)
./test-rust-100k.sh > results_rust.txt
```

### Quick Multi-Core Test

```bash
# 50k requests at 4 concurrency levels
./test-fastapi-multicore.sh
./test-rust-multicore.sh
```

## 📝 Reports

- **[Initial Benchmark](reports/report.md)**: Single-core performance comparison
- **[Multi-Core Report](reports/multicore_report.md)**: 8-worker scaling analysis
- **[100K Benchmark](reports/100k_benchmark_report.md)**: Sustained load testing

## 🎓 Lessons Learned

1. **Sequential testing is critical** on resource-limited machines (MacBooks)
2. **Rust dominates** for high-throughput, low-latency requirements
3. **FastAPI remains viable** for rapid development and moderate workloads (<5K RPS)
4. **Both scale well** to 1000 concurrent connections with proper configuration

## 🛠️ Technologies

- **Python**: 3.11-slim
- **Rust**: 1.91
- **FastAPI**: Latest with Uvicorn
- **Actix-Web**: Latest
- **Testing**: Apache Bench (ab)
- **Deployment**: Docker Compose

## 📄 License

MIT
