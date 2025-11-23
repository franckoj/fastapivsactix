# Multi-Core Scaling and High-Concurrency Benchmark

This plan outlines the configuration changes and test strategy for evaluating multi-core performance scaling.

## System Configuration
- **CPU Cores Available**: 8 cores
- **Target Worker Configuration**: 8 workers for maximum parallelism

## Proposed Changes

### Configuration Updates

#### [MODIFY] [python-fastapi-hello/Dockerfile](file:///Users/francisjoseph/Desktop/Projects/workspace/python-fastapi-hello/Dockerfile)
- Update `CMD` to use Uvicorn with 8 workers
- Add environment variable for worker count

#### [MODIFY] [rust-actix-hello/src/main.rs](file:///Users/francisjoseph/Desktop/Projects/workspace/rust-actix-hello/src/main.rs)
- Configure Actix-Web to use 8 worker threads explicitly

#### [NEW] [test-multicore.sh](file:///Users/francisjoseph/Desktop/Projects/workspace/test-multicore.sh)
- New script for high-concurrency testing
- Test concurrency levels: 100, 500, 1000, 2000
- Sustained load: 50,000 requests per test
- Capture resource usage throughout

## Test Matrix

| Test | Concurrency | Requests | Duration Estimate |
|------|-------------|----------|-------------------|
| Baseline | 100 | 10,000 | ~30-60s |
| High-1 | 500 | 50,000 | ~60-90s |
| High-2 | 1000 | 50,000 | ~60-90s |
| Extreme | 2000 | 50,000 | ~90-120s |

## Metrics to Capture

1. **Performance**: RPS, latency (mean, p50, p95, p99)
2. **Resource Usage**: CPU % (all cores), RAM usage
3. **Scaling Efficiency**: RPS per CPU core utilized

## Verification Plan

1. Configure both apps for 8-worker parallelism
2. Build and deploy containers
3. Run test suite with progressive concurrency levels
4. Analyze scaling efficiency and identify bottlenecks
5. Create comprehensive multi-core performance report
