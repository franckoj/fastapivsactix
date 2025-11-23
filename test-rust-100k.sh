#!/bin/bash

# 100k requests multi-core test for Rust

echo "🚀 Starting Rust container with multi-core configuration..."
docker-compose up -d --build rust-actix

# Wait for container to be ready
echo "⏳ Waiting for container to start..."
sleep 15

echo "🏥 Checking health endpoint..."
curl -s http://127.0.0.1:8080/health | jq .
echo ""

# Start resource monitoring
echo "📊 Starting resource monitoring..."
rm -f stats_rust_100k.log
echo "Timestamp,Container,CPU,Memory" > stats_rust_100k.log
(
    while true; do
        echo "--- $(date) ---" >> stats_rust_100k.log
        docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" rust-actix-hello >> stats_rust_100k.log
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
    echo "📊 Testing Rust / (8 workers)"
    echo "Concurrency: $concurrency | Total Requests: $requests"
    echo "=========================================="
    ab -n $requests -c $concurrency "$url"
}

echo ""
echo "=== RUST 100K SCALING TESTS ==="
echo ""

# Test 1: 100 concurrency, 100k requests
echo "### TEST 1: 100 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8080/" 100 100000

# Test 2: 500 concurrency, 100k requests
echo ""
echo "### TEST 2: 500 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8080/" 500 100000

# Test 3: 1000 concurrency, 100k requests
echo ""
echo "### TEST 3: 1000 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8080/" 1000 100000

# Test 4: 2000 concurrency, 100k requests
echo ""
echo "### TEST 4: 2000 Concurrency (100k requests) ###"
test_endpoint "http://127.0.0.1:8080/" 2000 100000

# Stop resource monitoring
echo ""
echo "🛑 Stopping resource monitoring..."
kill $STATS_PID

echo "🛑 Stopping container..."
docker-compose down

echo "✅ Rust 100k tests complete!"
echo "📊 Results saved to stats_rust_100k.log"
