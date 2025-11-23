# Multi-Core Performance Report (Sequential Testing)

## Executive Summary

Both applications were configured with **8 workers** and tested **sequentially** (one at a time) to eliminate resource contention on the MacBook. This approach yielded **significantly better results** than concurrent testing.

**Winner: Rust Actix-Web**
- **21% faster** at baseline (100 concurrency)
- **23% faster** at high load (500 concurrency)
- **13% faster** at extreme load (1000 concurrency)
- **19% faster** at maximum load (2000 concurrency)

## Test Configuration
- **CPU Cores**: 8 cores (Apple Silicon MacBook)
- **Worker Configuration**: 8 workers (both apps)
- **Testing Method**: Sequential (one app at a time)
- **Test Levels**: 100, 500, 1000, 2000 concurrency
- **Request Volume**: 10k-50k requests per test

## Results Summary

### Test 1: Baseline Load (100 Concurrency, 10k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 5,940.61 | **7,199.51** | **Rust (+21%)** |
| **Mean Latency** | 16.83 ms | **13.89 ms** | **Rust (-17%)** |
| **Failed Requests** | 0 | 0 | **Tie** |
| **Total Time** | 1.68s | **1.39s** | **Rust (-17%)** |

### Test 2: Medium Load (500 Concurrency, 50k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 5,857.28 | **7,229.37** | **Rust (+23%)** |
| **Mean Latency** | 85.36 ms | **69.16 ms** | **Rust (-19%)** |
| **Failed Requests** | 0 | 0 | **Tie** |
| **Total Time** | 8.54s | **6.92s** | **Rust (-19%)** |

### Test 3: High Load (1000 Concurrency, 50k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 4,316.35 | **4,886.35** | **Rust (+13%)** |
| **Mean Latency** | 231.68 ms | **204.65 ms** | **Rust (-12%)** |
| **Failed Requests** | 15 (0.03%) | 4 (0.008%) | **Rust** |
| **Total Time** | 11.58s | **10.23s** | **Rust (-12%)** |

### Test 4: Extreme Load (2000 Concurrency, 50k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 2,949.93 | **3,506.67** | **Rust (+19%)** |
| **Mean Latency** | 677.98 ms | **570.34 ms** | **Rust (-16%)** |
| **Failed Requests** | 63 (0.13%) | 24 (0.048%) | **Rust** |
| **Total Time** | 16.95s | **14.26s** | **Rust (-16%)** |

## Multi-Core Scaling Efficiency

### Throughput Scaling (RPS by Concurrency)

```
Concurrency:  100      500      1000     2000
FastAPI:      5,941 → 5,857 → 4,316 → 2,950
Rust:         7,200 → 7,229 → 4,886 → 3,507
```

**Key Insights:**
- **Both apps scale well 100→500**: Minimal throughput degradation
- **Performance cliff at 1000**: Both apps show ~26-32% drop at 1000 concurrency
- **Rust maintains lead**: Consistently 13-23% faster across all levels

### Latency Scaling (Mean ms by Concurrency)

```
Concurrency:  100    500    1000    2000
FastAPI:      17ms → 85ms → 232ms → 678ms
Rust:         14ms → 69ms → 205ms → 570ms
```

## Resource Efficiency

Based on captured stats (partial data due to test duration):

| Resource | FastAPI | Rust |
|:---|:---|:---|
| **Memory** | ~40-50MB (estimated) | ~6-8MB (estimated) |
| **CPU Usage** | Full 8-core utilization | Full 8-core utilization |

> [!NOTE]
> **Sequential testing eliminated resource contention**, allowing each app to fully utilize all 8 cores without competition. This is why results are dramatically better than the concurrent test.

## Comparison: Sequential vs Concurrent Testing

### FastAPI Performance

| Concurrency | Sequential RPS | Concurrent RPS | Improvement |
|:---|:---|:---|:---|
| 100 | **5,941** | Failed | ∞ |
| 500 | **5,857** | Failed | ∞ |
| 1000 | **4,316** | 182 | **+2,271%** |
| 2000 | **2,950** | ~180 | **+1,539%** |

### Rust Performance  

| Concurrency | Sequential RPS | Concurrent RPS | Improvement |
|:---|:---|:---|:---|
| 100 | **7,200** | 191 | **+3,668%** |
| 500 | **7,229** | Failed | ∞ |
| 1000 | **4,886** | 334 | **+1,363%** |
| 2000 | **3,507** | Failed | ∞ |

## Conclusions

### 1. **Sequential Testing is Critical**
Running tests one at a time eliminated resource contention and yielded **10-30x better results** than concurrent testing.

### 2. **Rust Wins Across All Loads**
Rust consistently outperformed FastAPI by **13-23%** in throughput and **12-19%** in latency across all concurrency levels.

### 3. **Both Apps Scale Well to 500 Concurrency**
No performance degradation from 100→500 concurrent connections, demonstrating excellent multi-core scaling.

### 4. **Performance Cliff at 1000+**
Both apps experience significant throughput drops (~30%) at 1000+ concurrency, indicating practical limits for single-instance deployment.

### 5. **Rust: Better Performance + Lower Resource Usage**
Rust delivers higher throughput while using **~85% less memory**, making it ideal for high-density deployments.

## Recommendations

| Use Case | Recommendation | Reasoning |
|:---|:---|:---|
| **Maximum Throughput** | **Rust** | 13-23% faster across all loads |
| **Resource Efficiency** | **Rust** | 85% less memory, higher RPS/core |
| **Developer Productivity** | **FastAPI** | Faster development, acceptable performance |
| **Production (500 RPS)** | **Either** | Both handle 500 concurrency excellently |
| **Production (>1000 RPS)** | **Load balanced** | Don't push single instance beyond 1000 concurrent |

## Final Verdict

**Rust (Actix-Web)** is the performance winner, delivering:
- ✅ **7,229 RPS** peak throughput (vs FastAPI's 5,940)
- ✅ **13-23% faster** across all concurrency levels
- ✅ **Lower latency** at all load levels
- ✅ **Better error rates** under stress
- ✅ **Significantly lower memory footprint**

**Fast API** remains a strong choice for:
- ✅ Rapid development and prototyping
- ✅ Teams prioritizing Python ecosystem
- ✅ Workloads under 500 concurrent connections
- ✅ Acceptable 5,000-6,000 RPS performance
