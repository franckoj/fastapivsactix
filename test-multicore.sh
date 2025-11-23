#!/bin/bash

# Multi-core scaling performance test with progressive concurrency

echo "🚀 Starting Docker containers with multi-core configuration..."
docker-compose up -d --build

# Wait for containers to be ready
echo "⏳ Waiting for containers to start..."
sleep 15

echo "🏥 Checking health endpoints..."
echo "Python FastAPI Health:"
curl -s http://127.0.0.1:8000/health | jq .
echo ""
echo "Rust Actix Health:"
curl -s http://127.0.0.1:8080/health | jq .
echo ""

# Start resource monitoring
echo "📊 Starting resource monitoring..."
rm -f stats_multicore.log
echo "Timestamp,Container,CPU,Memory" > stats_multicore.log
(
    while true; do
        echo "--- $(date) ---" >> stats_multicore.log
        docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" >> stats_multicore.log
        sleep 1
    done
) &
STATS_PID=$!

# Function to test an endpoint with specified concurrency
test_endpoint() {
    local url=$1
    local name=$2
    local endpoint=$3
    local concurrency=$4
    local requests=$5
    
    echo ""
    echo "=========================================="
    echo "📊 Testing $name $endpoint"
    echo "Concurrency: $concurrency | Total Requests: $requests"
    echo "=========================================="
    echo "GET $url$endpoint"
    ab -n $requests -c $concurrency "$url$endpoint"
}

echo ""
echo "=== MULTI-CORE SCALING TESTS ==="
echo ""

# Test 1: Baseline (100 concurrency, 10k requests)
echo "### TEST 1: Baseline (100 concurrency) ###"
test_endpoint "http://127.0.0.1:8000" "FastAPI" "/" 100 10000
test_endpoint "http://127.0.0.1:8080" "Rust" "/" 100 10000

# Test 2: Medium load (500 concurrency, 50k requests)
echo ""
echo "### TEST 2: Medium Load (500 concurrency) ###"
test_endpoint "http://127.0.0.1:8000" "FastAPI" "/" 500 50000
test_endpoint "http://127.0.0.1:8080" "Rust" "/" 500 50000

# Test 3: High load (1000 concurrency, 50k requests)
echo ""
echo "### TEST 3: High Load (1000 concurrency) ###"
test_endpoint "http://127.0.0.1:8000" "FastAPI" "/" 1000 50000
test_endpoint "http://127.0.0.1:8080" "Rust" "/" 1000 50000

# Test 4: Extreme load (2000 concurrency, 50k requests)
echo ""
echo "### TEST 4: Extreme Load (2000 concurrency) ###"
test_endpoint "http://127.0.0.1:8000" "FastAPI" "/" 2000 50000
test_endpoint "http://127.0.0.1:8080" "Rust" "/" 2000 50000

# Stop resource monitoring
echo ""
echo "🛑 Stopping resource monitoring..."
kill $STATS_PID

echo "🛑 Stopping containers..."
docker-compose down

echo "✅ Multi-core scaling tests complete!"
echo "📊 Results saved to benchmark output and stats_multicore.log"
