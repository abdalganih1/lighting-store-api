#!/bin/bash

# API Base URL
BASE_URL="http://127.0.0.1:8000/api"

# Categories Endpoints

echo "=== Testing Categories Endpoints ==="

# First, let's get a token for authenticated requests
echo -e "\nGetting authentication token..."
TOKEN_RESPONSE=$(curl -s -X POST "$BASE_URL/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john.doe.unique@example.com",
    "password": "newsecurepassword123"
  }')

# Extract token from response (this is a simplified approach)
TOKEN=$(echo $TOKEN_RESPONSE | sed -n 's/.*"access_token":"\([^"]*\)".*/\1/p')

if [ -z "$TOKEN" ]; then
  echo "Failed to get authentication token. Exiting."
  exit 1
fi

echo "Token obtained successfully."

# 1. Get all categories
echo -e "\n1. Get all categories:"
curl -X GET "$BASE_URL/categories" \
  -H "Content-Type: application/json"

# 2. Get a specific category by ID
echo -e "\n\n2. Get a specific category by ID (ID: 1):"
curl -X GET "$BASE_URL/categories/1" \
  -H "Content-Type: application/json"

# 3. Get a non-existent category (should fail)
echo -e "\n\n3. Get a non-existent category (should fail):"
curl -X GET "$BASE_URL/categories/999" \
  -H "Content-Type: application/json"

# 4. Create a new category
echo -e "\n\n4. Create a new category:"
curl -X POST "$BASE_URL/categories" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Smart Lighting"
  }'

# 5. Create a category with duplicate name (should fail)
echo -e "\n\n5. Create a category with duplicate name (should fail):"
curl -X POST "$BASE_URL/categories" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Chandeliers"
  }'

# 6. Create a category without name (should fail)
echo -e "\n\n6. Create a category without name (should fail):"
curl -X POST "$BASE_URL/categories" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
  }'

# 7. Update a category
echo -e "\n\n7. Update a category (ID: 1):"
curl -X PUT "$BASE_URL/categories/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Modern Chandeliers"
  }'

# 8. Update a category with duplicate name (should fail)
echo -e "\n\n8. Update a category with duplicate name (should fail):"
curl -X PUT "$BASE_URL/categories/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Pendant Lights"
  }'

# 9. Update a non-existent category (should fail)
echo -e "\n\n9. Update a non-existent category (should fail):"
curl -X PUT "$BASE_URL/categories/999" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "New Category Name"
  }'

# 10. Delete a category
echo -e "\n\n10. Delete a category (ID: 3):"
curl -X DELETE "$BASE_URL/categories/3" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN"

# 11. Delete a non-existent category (should fail)
echo -e "\n\n11. Delete a non-existent category (should fail):"
curl -X DELETE "$BASE_URL/categories/999" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN"

# 12. Try to create a category without authentication (should fail)
echo -e "\n\n12. Try to create a category without authentication (should fail):"
curl -X POST "$BASE_URL/categories" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Unauthorized Category"
  }'

echo -e "\n\n=== Categories Tests Complete ==="
