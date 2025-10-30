#!/bin/bash

# API Base URL
BASE_URL="http://127.0.0.1:8000/api"

# Products Endpoints

echo "=== Testing Products Endpoints ==="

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

# 1. Get all products
echo -e "\n1. Get all products:"
curl -X GET "$BASE_URL/products" \
  -H "Content-Type: application/json"

# 2. Get all products with pagination
echo -e "\n\n2. Get all products with pagination (limit=5, offset=0):"
curl -X GET "$BASE_URL/products?limit=5&offset=0" \
  -H "Content-Type: application/json"

# 3. Get a specific product by ID
echo -e "\n\n3. Get a specific product by ID (ID: 1):"
curl -X GET "$BASE_URL/products/1" \
  -H "Content-Type: application/json"

# 4. Get a non-existent product (should fail)
echo -e "\n\n4. Get a non-existent product (should fail):"
curl -X GET "$BASE_URL/products/999" \
  -H "Content-Type: application/json"

# 5. Get products by category ID
echo -e "\n\n5. Get products by category ID (ID: 1):"
curl -X GET "$BASE_URL/products/category/1" \
  -H "Content-Type: application/json"

# 6. Get products by non-existent category ID (should fail)
echo -e "\n\n6. Get products by non-existent category ID (should fail):"
curl -X GET "$BASE_URL/products/category/999" \
  -H "Content-Type: application/json"

# 7. Create a new product
echo -e "\n\n7. Create a new product:"
curl -X POST "$BASE_URL/products" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "category_id": 1,
    "name": "Modern LED Lamp",
    "price": 49.99,
    "image": "/path/to/led-lamp.jpg",
    "colors": [1, 2]
  }'

# 8. Create a product with invalid category ID (should fail)
echo -e "\n\n8. Create a product with invalid category ID (should fail):"
curl -X POST "$BASE_URL/products" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "category_id": 999,
    "name": "Invalid Category Product",
    "price": 49.99,
    "image": "/path/to/product.jpg",
    "colors": [1, 2]
  }'

# 9. Create a product with missing required fields (should fail)
echo -e "\n\n9. Create a product with missing required fields (should fail):"
curl -X POST "$BASE_URL/products" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Incomplete Product"
  }'

# 10. Update a product
echo -e "\n\n10. Update a product (ID: 1):"
curl -X PUT "$BASE_URL/products/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Updated Modern Chandelier",
    "price": 150.00,
    "colors": [1, 2, 3]
  }'

# 11. Update a non-existent product (should fail)
echo -e "\n\n11. Update a non-existent product (should fail):"
curl -X PUT "$BASE_URL/products/999" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Updated Non-existent Product",
    "price": 99.99
  }'

# 12. Delete a product
echo -e "\n\n12. Delete a product (ID: 2):"
curl -X DELETE "$BASE_URL/products/2" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN"

# 13. Delete a non-existent product (should fail)
echo -e "\n\n13. Delete a non-existent product (should fail):"
curl -X DELETE "$BASE_URL/products/999" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN"

# 14. Try to create a product without authentication (should fail)
echo -e "\n\n14. Try to create a product without authentication (should fail):"
curl -X POST "$BASE_URL/products" \
  -H "Content-Type: application/json" \
  -d '{
    "category_id": 1,
    "name": "Unauthorized Product",
    "price": 29.99,
    "image": "/path/to/unauthorized.jpg",
    "colors": [1]
  }'

echo -e "\n\n=== Products Tests Complete ==="
