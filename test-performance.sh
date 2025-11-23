#!/bin/bash

# Performance testing script for both APIs

echo "🚀 Starting Docker containers..."
docker-compose up -d --build

# Wait for containers to be ready
echo "⏳ Waiting for containers to start..."
sleep 10

echo "🏥 Checking health endpoints..."
echo "Python FastAPI Health:"
curl -s http://127.0.0.1:8000/health | jq .
echo ""
echo "Rust Actix Health:"
curl -s http://127.0.0.1:8080/health | jq .
echo ""

# Start resource monitoring
echo "📊 Starting resource monitoring..."
rm -f stats.log
echo "Timestamp,Container,CPU,Memory" > stats.log
(
    while true; do
        echo "--- $(date) ---" >> stats.log
        docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" >> stats.log
        sleep 1
    done
) &
STATS_PID=$!

# Function to test an endpoint
test_endpoint() {
    local url=$1
    local name=$2
    local endpoint=$3
    local method=${4:-GET}
    
    echo "📊 Testing $name $endpoint with $method..."
    
    if [ "$method" = "POST" ]; then
        echo "POST $url$endpoint"
        # Create a temporary file for POST data if needed, or just send empty/simple data
        # For this simple hello world, we might not strictly need a body if the endpoint handles it,
        # but ab requires a file for POST data.
        echo '{"name": "benchmark"}' > post_data.json
        ab -n 1000 -c 100 -p post_data.json -T application/json "$url$endpoint"
        rm post_data.json
    else
        echo "GET $url$endpoint"
        ab -n 1000 -c 100 "$url$endpoint"
    fi
}

echo ""
echo "=== PERFORMANCE TESTING ==="
echo ""

# Test root endpoints
test_endpoint "http://127.0.0.1:8000" "Python FastAPI" "/"
echo ""
test_endpoint "http://127.0.0.1:8080" "Rust Actix" "/"
echo ""

# Test hello endpoints
test_endpoint "http://127.0.0.1:8000" "Python FastAPI" "/hello?name=benchmark"
echo ""
test_endpoint "http://127.0.0.1:8080" "Rust Actix" "/hello?name=benchmark"
echo ""

# Test POST endpoints
test_endpoint "http://127.0.0.1:8000" "Python FastAPI" "/hello" "POST"
echo ""
test_endpoint "http://127.0.0.1:8080" "Rust Actix" "/hello" "POST"
echo ""

# Stop resource monitoring
kill $STATS_PID

echo "🛑 Stopping containers..."
docker-compose down

echo "✅ Performance testing complete!"