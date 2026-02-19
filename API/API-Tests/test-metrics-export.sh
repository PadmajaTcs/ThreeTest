#!/bin/bash

# Test script to verify metrics export functionality

echo "=== Testing Metrics Export Functionality ==="

# Create a test directory if it doesn't exist
mkdir -p test-results

# Create a dummy test results file (simulating Playwright output)
cat > test-results/e2e-json-results.json << EOF
{
  "config": {
    "rootDir": "/Users/artshllaku/Desktop/who/bmsdevops/API/API-Tests/tests"
  },
  "suites": [
    {
      "title": "global.setup.ts",
      "specs": [
        {
          "title": "Validate environment variables @envvars",
          "tags": ["envvars"],
          "tests": [
            {
              "projectName": "setup",
              "results": [
                {
                  "status": "passed"
                }
              ]
            }
          ]
        }
      ]
    },
    {
      "title": "test-suite-1",
      "specs": [
        {
          "title": "Security test 1 @security @v4",
          "tags": ["security", "v4"],
          "tests": [
            {
              "projectName": "phase4",
              "results": [
                {
                  "status": "passed"
                }
              ]
            }
          ]
        },
        {
          "title": "Functional test 1 @functional @v4",
          "tags": ["functional", "v4"],
          "tests": [
            {
              "projectName": "phase4",
              "results": [
                {
                  "status": "passed"
                }
              ]
            }
          ]
        },
        {
          "title": "Other test 1 @v3",
          "tags": ["v3"],
          "tests": [
            {
              "projectName": "phase3",
              "results": [
                {
                  "status": "failed"
                }
              ]
            }
          ]
        }
      ]
    }
  ]
}
EOF

echo "✅ Created dummy test results file"

# Run the test results analyzer
echo "=== Running Test Results Analyzer ==="
npm run test.results.analyze

# Check if metrics file was generated
if [ -f "test-results/test-results.json" ]; then
  echo "✅ Metrics file generated successfully"
  echo "=== Metrics File Content ==="
  cat test-results/test-results.json
else
  echo "❌ Metrics file not generated"
  exit 1
fi

# Check if metrics file contains expected data
if grep -q '"summary":' test-results/test-results.json && grep -q '"byType":' test-results/test-results.json && grep -q '"byVersion":' test-results/test-results.json; then
  echo "✅ Metrics file contains expected data structure"
else
  echo "❌ Metrics file doesn't contain expected data structure"
  exit 1
fi

# Clean up
rm -f test-results/e2e-json-results.json
rm -f test-results/test-results.json
echo "✅ Cleaned up test files"

echo "=== Metrics Export Functionality Test PASSED ==="
exit 0
