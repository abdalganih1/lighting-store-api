#!/bin/bash

# API Base URL
BASE_URL="http://127.0.0.1:8000/api"

# Bookings Endpoints

echo "=== Testing Bookings Endpoints ==="

# First, let's get a token for authenticated requests
echo -e "\nGetting authentication token..."
TOKEN_RESPONSE=$(curl -s -X POST "$BASE_URL/login" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "email": "john.doe.unique@example.com",
    "password": "newsecurepassword123"
  }')

# Extract token from response using jq
TOKEN=$(echo $TOKEN_RESPONSE | sed -n 's/.*"access_token":"\([^"]*\)".*/\1/p')

if [ -z "$TOKEN" ] || [ "$TOKEN" == "null" ]; then
  echo "Failed to get authentication token. Exiting."
  exit 1
fi

echo "Token obtained successfully."

# 1. Get user bookings by user ID
echo -e "\n1. Get user bookings by user ID (ID: 1):"
curl -X GET "$BASE_URL/user-bookings/1" \
  -H "Content-Type: application/json"

# 2. Get bookings for non-existent user (should fail)
echo -e "\n\n2. Get bookings for non-existent user (should fail):"
curl -X GET "$BASE_URL/user-bookings/999" \
  -H "Content-Type: application/json"

# 3. Create a new booking
echo -e "\n\n3. Create a new booking:"
curl -X POST "$BASE_URL/bookings" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "user_id": 1,
    "products": [
      {
        "product_id": 1,
        "quantity": 2
      },
      {
        "product_id": 3,
        "quantity": 1
      }
    ]
  }'

# 4. Create a booking with non-existent product (should fail)
echo -e "\n\n4. Create a booking with non-existent product (should fail):"
curl -X POST "$BASE_URL/bookings" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "user_id": 1,
    "products": [
      {
        "product_id": 999,
        "quantity": 1
      }
    ]
  }'

# 5. Create a booking with invalid quantity (should fail)
echo -e "\n\n5. Create a booking with invalid quantity (should fail):"
curl -X POST "$BASE_URL/bookings" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "user_id": 1,
    "products": [
      {
        "product_id": 1,
        "quantity": 0
      }
    ]
  }'

# 6. Create a booking with missing required fields (should fail)
echo -e "\n\n6. Create a booking with missing required fields (should fail):"
curl -X POST "$BASE_URL/bookings" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "user_id": 1
  }'

# 7. Create a booking with non-existent user (should fail)
echo -e "\n\n7. Create a booking with non-existent user (should fail):"
curl -X POST "$BASE_URL/bookings" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "user_id": 999,
    "products": [
      {
        "product_id": 1,
        "quantity": 1
      }
    ]
  }'

# 8. Try to create a booking without authentication (should fail)
echo -e "\n\n8. Try to create a booking without authentication (should fail):"
curl -X POST "$BASE_URL/bookings" \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": 1,
    "products": [
      {
        "product_id": 1,
        "quantity": 1
      }
    ]
  }'

echo -e "\n\n=== Bookings Tests Complete ==="
