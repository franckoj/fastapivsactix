#!/bin/bash

# Multi-core scaling test for FastAPI only

echo "🚀 Starting FastAPI container with multi-core configuration..."
docker-compose up -d --build python-fastapi

# Wait for container to be ready
echo "⏳ Waiting for container to start..."
sleep 15

echo "🏥 Checking health endpoint..."
curl -s http://127.0.0.1:8000/health | jq .
echo ""

# Start resource monitoring
echo "📊 Starting resource monitoring..."
rm -f stats_fastapi_multicore.log
echo "Timestamp,Container,CPU,Memory" > stats_fastapi_multicore.log
(
    while true; do
        echo "--- $(date) ---" >> stats_fastapi_multicore.log
        docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" python-fastapi-hello >> stats_fastapi_multicore.log
        sleep 1
    done
) &
STATS_PID=$!

# Function to test an endpoint with specified concurrency
test_endpoint() {
    local url=$1
    local concurrency=$2
    local requests=$3
    
    echo ""
    echo "=========================================="
    echo "📊 Testing FastAPI / (8 workers)"
    echo "Concurrency: $concurrency | Total Requests: $requests"
    echo "=========================================="
    ab -n $requests -c $concurrency "$url"
}

echo ""
echo "=== FASTAPI MULTI-CORE SCALING TESTS ==="
echo ""

# Test 1: Baseline (100 concurrency, 10k requests)
echo "### TEST 1: Baseline (100 concurrency) ###"
test_endpoint "http://127.0.0.1:8000/" 100 10000

# Test 2: Medium load (500 concurrency, 50k requests)
echo ""
echo "### TEST 2: Medium Load (500 concurrency) ###"
test_endpoint "http://127.0.0.1:8000/" 500 50000

# Test 3: High load (1000 concurrency, 50k requests)
echo ""
echo "### TEST 3: High Load (1000 concurrency) ###"
test_endpoint "http://127.0.0.1:8000/" 1000 50000

# Test 4: Extreme load (2000 concurrency, 50k requests)
echo ""
echo "### TEST 4: Extreme Load (2000 concurrency) ###"
test_endpoint "http://127.0.0.1:8000/" 2000 50000

# Stop resource monitoring
echo ""
echo "🛑 Stopping resource monitoring..."
kill $STATS_PID

echo "🛑 Stopping container..."
docker-compose down

echo "✅ FastAPI multi-core scaling tests complete!"
echo "📊 Results saved to stats_fastapi_multicore.log"
