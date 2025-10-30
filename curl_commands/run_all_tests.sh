#!/bin/bash

# Master script to run all API endpoint tests
# This script executes all endpoint test scripts and saves the responses

echo "=== Running All API Endpoint Tests ==="

# Create a directory for test results if it doesn't exist
mkdir -p test_results

# Get current timestamp for the test run
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
RESULTS_DIR="test_results/$TIMESTAMP"
mkdir -p "$RESULTS_DIR"

echo "Test results will be saved to: $RESULTS_DIR"
echo ""

# Function to run a test script and save the output
run_test() {
  local script_name=$1
  local output_file="$RESULTS_DIR/${script_name%.sh}_output.txt"

  echo "Running $script_name..."
  echo "=====================================" > "$output_file"
  echo "Test: $script_name" >> "$output_file"
  echo "Timestamp: $(date)" >> "$output_file"
  echo "=====================================" >> "$output_file"
  echo "" >> "$output_file"

  # Make the script executable
  chmod +x "curl_commands/$script_name"

  # Run the script and append output to the file
  bash "curl_commands/$script_name" >> "$output_file" 2>&1

  echo "Completed. Output saved to: $output_file"
  echo ""
}

# Run all test scripts
run_test "auth_commands.sh"
run_test "password_reset_commands.sh"
run_test "categories_commands.sh"
run_test "products_commands.sh"
run_test "search_commands.sh"
run_test "bookings_commands.sh"

echo "=== All Tests Completed ==="
echo "Results saved to: $RESULTS_DIR"

# Create a summary file
SUMMARY_FILE="$RESULTS_DIR/summary.txt"
echo "API Test Summary" > "$SUMMARY_FILE"
echo "Timestamp: $(date)" >> "$SUMMARY_FILE"
echo "=================" >> "$SUMMARY_FILE"
echo "" >> "$SUMMARY_FILE"

# Count the number of tests run (approximate)
echo "Test scripts executed:" >> "$SUMMARY_FILE"
echo "- Authentication: auth_commands.sh" >> "$SUMMARY_FILE"
echo "- Password Reset: password_reset_commands.sh" >> "$SUMMARY_FILE"
echo "- Categories: categories_commands.sh" >> "$SUMMARY_FILE"
echo "- Products: products_commands.sh" >> "$SUMMARY_FILE"
echo "- Search: search_commands.sh" >> "$SUMMARY_FILE"
echo "- Bookings: bookings_commands.sh" >> "$SUMMARY_FILE"
echo "" >> "$SUMMARY_FILE"
echo "Total test scripts: 6" >> "$SUMMARY_FILE"

echo "Summary created: $SUMMARY_FILE"
