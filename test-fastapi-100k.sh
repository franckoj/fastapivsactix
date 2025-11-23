#!/bin/bash

# 100k requests multi-core test for FastAPI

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
rm -f stats_fastapi_100k.log
echo "Timestamp,Container,CPU,Memory" > stats_fastapi_100k.log
(
    while true; do
        echo "--- $(date) ---" >> stats_fastapi_100k.log
        docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" python-fastapi-hello >> stats_fastapi_100k.log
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
echo "=== FASTAPI 100K SCALING TESTS ==="
echo ""

# Test 1: 100 concurrency, 100k requests
echo "### TEST 1: 100 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8000/" 100 100000

# Test 2: 500 concurrency, 100k requests
echo ""
echo "### TEST 2: 500 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8000/" 500 100000

# Test 3: 1000 concurrency, 100k requests
echo ""
echo "### TEST 3: 1000 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8000/" 1000 100000

# Test 4: 2000 concurrency, 100k requests
echo ""
echo "### TEST 4: 2000 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8000/" 2000 100000

# Stop resource monitoring
echo ""
echo "🛑 Stopping resource monitoring..."
kill $STATS_PID

echo "🛑 Stopping container..."
docker-compose down

echo "✅ FastAPI 100k tests complete!"
echo "📊 Results saved to stats_fastapi_100k.log"
