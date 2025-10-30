#!/bin/bash

# Base URL
BASE_URL="http://127.0.0.1:8000/api"
# Output file for logging
OUTPUT_FILE="../test_results/product_upload_tests_$(date +"%Y%m%d_%H%M%S").log"
mkdir -p ../test_results

# Function to log output
log() {
    echo "$@" | tee -a "$OUTPUT_FILE"
}

# Get authentication token
log "--- Getting Authentication Token ---"
TOKEN_RESPONSE=$(curl -s -X POST "$BASE_URL/register" -H "Content-Type: application/json" -d '{"name": "Test User", "email": "testuser@example.com", "password": "password", "password_confirmation": "password"}')
TOKEN=$(curl -s -X POST $BASE_URL/login -H "Content-Type: application/json" -d '{"email": "testuser@example.com", "password": "password"}')
ACCESS_TOKEN=$(echo $TOKEN | grep -o '"access_token":"[^" ]*' | cut -d'"' -f4)

if [ -z "$ACCESS_TOKEN" ]; then
    log "Error: Failed to get authentication token."
    log "Response: $TOKEN"
    exit 1
fi
log "Successfully obtained auth token."

# Download a dummy image file
curl -s -o dummy_image.png https://i.imgur.com/lB6g4a9.png
log "Downloaded dummy_image.png for testing."

# --- Test 1: Create product with file upload ---
log "\n--- Test 1: Create a new product with an image file upload ---"
CREATE_RESPONSE=$(curl -s -X POST "$BASE_URL/products" \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Accept: application/json" \
  -F "name=New Product with Image File" \
  -F "price=150.50" \
  -F "category_id=1" \
  -F "colors[0]=1" \
  -F "colors[1]=2" \
  -F "image=@dummy_image.png;filename=dummy_image.png;type=image/png")

log "Request to create product with image file sent."
log "Response: $CREATE_RESPONSE"

# Extract product ID
PRODUCT_ID=$(echo $CREATE_RESPONSE | grep -o '"product_id":[0-9]*' | cut -d':' -f2)

if [ -z "$PRODUCT_ID" ]; then
    log "Error: Failed to create product or parse product ID."
else
    log "Product created with ID: $PRODUCT_ID"
fi


# --- Test 2: Create product with image URL ---
log "\n--- Test 2: Create a new product with an image URL ---"
CREATE_URL_RESPONSE=$(curl -s -X POST "$BASE_URL/products" \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Accept: application/json" \
  -F "name=New Product with Image URL" \
  -F "price=200.00" \
  -F "category_id=2" \
  -F "colors[0]=3" \
  -F "image=https://example.com/image.png")

log "Request to create product with image URL sent."
log "Response: $CREATE_URL_RESPONSE"


# --- Test 3: Update product with a new file upload ---
if [ ! -z "$PRODUCT_ID" ]; then
    curl -s -o new_dummy_image.png https://i.imgur.com/lB6g4a9.png
    log "\n--- Test 3: Update product $PRODUCT_ID with a new image file ---"
    UPDATE_RESPONSE=$(curl -s -X POST "$BASE_URL/products/$PRODUCT_ID" \
      -H "Authorization: Bearer $ACCESS_TOKEN" \
      -H "Accept: application/json" \
      -F "_method=PUT" \
      -F "name=Updated Product Name" \
      -F "price=160.00" \
      -F "image=@new_dummy_image.png;filename=new_dummy_image.png;type=image/png")

    log "Request to update product with new image file sent."
    log "Response: $UPDATE_RESPONSE"
    rm new_dummy_image.png
fi

# Cleanup
rm dummy_image.png
log "\n--- Tests finished. Cleaned up dummy files. ---"
