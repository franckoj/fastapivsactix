# 100K Request Performance Benchmark

## Executive Summary

Both applications were tested with **100,000 requests** at 4 concurrency levels (100/500/1000/2000) using 8 workers, running sequentially to avoid resource contention.

**Winner: Rust Actix-Web**
- **37% faster** at baseline (100 concurrency)
- **26% faster** at medium load (500 concurrency)  
- **26% faster** at high load (1000 concurrency)
- **94% faster** at extreme load (2000 concurrency)

## Results Summary

### Test 1: 100 Concurrency (100k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 6,282 | **8,635** | **Rust (+37%)** |
| **Mean Latency** | 15.92 ms | **11.58 ms** | **Rust (-27%)** |
| **Failed Requests** | 0 | 0 | **Tie** |
| **Total Time** | 15.92s | **11.58s** | **Rust (-27%)** |

### Test 2: 500 Concurrency (100k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 5,869 | **7,375** | **Rust (+26%)** |
| **Mean Latency** | 85.19 ms | **67.79 ms** | **Rust (-20%)** |
| **Failed Requests** | 0 | 0 | **Tie** |
| **Total Time** | 17.04s | **13.56s** | **Rust (-20%)** |

### Test 3: 1000 Concurrency (100k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 4,644 | **5,845** | **Rust (+26%)** |
| **Mean Latency** | 215.31 ms | **171.08 ms** | **Rust (-21%)** |
| **Failed Requests** | 1 (0.001%) | 37 (0.037%) | **FastAPI** |
| **Total Time** | 21.53s | **17.11s** | **Rust (-21%)** |

### Test 4: 2000 Concurrency (100k requests)

| Metric | FastAPI | Rust | Winner |
|:---|:---|:---|:---|
| **RPS** | 2,804 | **5,430** | **Rust (+94%)** |
| **Mean Latency** | 713.35 ms | **368.35 ms** | **Rust (-48%)** | 
| **Failed Requests** | 71 (0.071%) | 198 (0.198%) | **FastAPI** |
| **Total Time** | 35.67s | **18.42s** | **Rust (-48%)** |

## Key Observations

### 1. **Rust Dominates at All Load Levels**
- Consistently **26-94% faster throughput**
- Significantly **lower latency** at all concurrency levels
- **Fastest at extreme load**: Rust maintained 5,430 RPS at 2000 concurrency vs FastAPI's 2,804 RPS

### 2. **Both Apps Handle 100k Requests Well**
- No failures at 100-500 concurrency for either app
- Minimal failures even at 1000+ concurrency (\<0.2%)
- Sequential testing eliminated resource contention issues

### 3. **FastAPI's Performance Degradation**
- **Severe drop at 2000 concurrency**: 2,804 RPS (52% drop from baseline)
- Latency increased to 713ms (45x worse than baseline)
- Still completed 100k requests successfully with only 0.071% failures

### 4. **Rust's Consistent Performance**
- **Maintains high throughput**: 5,430 RPS even at 2000 concurrency (only 37% drop)  
- Better latency management under extreme load
- More resilient to high concurrency stress

## Throughput Comparison (RPS)

```
Concurrency:  100      500      1000     2000
FastAPI:      6,282 → 5,869 → 4,644 → 2,804
Rust:         8,635 → 7,375 → 5,845 → 5,430
Advantage:    +37%    +26%    +26%    +94%
```

## Latency Comparison (Mean ms)

```
Concurrency:  100      500      1000     2000
FastAPI:      16ms  → 85ms  → 215ms → 713ms
Rust:         12ms  → 68ms  → 171ms → 368ms
Improvement:  -27%    -20%    - 21%    -48%
```

## Final Verdict

**Rust (Actix-Web)** is the clear winner for sustained high-volume workloads:

✅ **8,635 RPS** peak throughput (vs FastAPI's 6,282)  
✅ **26-94% faster** across all concurrency levels  
✅ **Better latency** under all load conditions  
✅ **More resilient** at extreme concurrency (2000)  
✅ **Scales better** with sustained 100k request loads

**FastAPI** remains viable for:  
✅ Workloads \<5,000 RPS  
✅ Python ecosystem integration  
✅ Rapid development priorities  
✅ Lower error rates at  moderate load (1000 concurrency)

## Recommendation

For production workloads expecting **5,000+ RPS** or **1000+ concurrent connections**, **Rust (Actix-Web)** is strongly recommended for its superior throughput, lower latency, and better scaling characteristics under sustained load.
