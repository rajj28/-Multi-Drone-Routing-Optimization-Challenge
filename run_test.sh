#!/bin/bash

# Run test script for drone routing solution

echo "🚁 Multi-Drone Routing Optimization Test"
echo "=========================================="
echo ""

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed"
    exit 1
fi

echo "✅ Python 3 found: $(python3 --version)"
echo ""

# Run small test case
echo "📦 Running small test case..."
echo "Input: test_cases/sample_small.json"
echo ""

start_time=$(date +%s%N)
python3 solution_current.py < test_cases/sample_small.json > output_small.json 2>&1
exit_code=$?
end_time=$(date +%s%N)

elapsed_ms=$(( (end_time - start_time) / 1000000 ))

if [ $exit_code -eq 0 ]; then
    echo "✅ Solution completed successfully"
    echo "⏱️  Runtime: ${elapsed_ms}ms"
    echo ""
    
    # Validate output
    if [ -f output_small.json ]; then
        deliveries=$(python3 -c "
import json
try:
    data = json.load(open('output_small.json'))
    manifest = data.get('flight_manifest', [])
    delivered = set()
    for drone in manifest:
        for step in drone.get('path', []):
            if step.get('action') == 'DELIVER':
                delivered.add(step.get('delivery_id'))
    print(f'Deliveries: {len(delivered)}/5')
    print(f'Drones used: {len(manifest)}')
except Exception as e:
    print(f'Error parsing output: {e}')
" 2>&1)
        echo "$deliveries"
        echo ""
        echo "📄 Output saved to: output_small.json"
    else
        echo "⚠️  No output file generated"
    fi
else
    echo "❌ Solution failed with exit code: $exit_code"
    exit 1
fi

echo ""
echo "=========================================="
echo "✨ Test completed!"
