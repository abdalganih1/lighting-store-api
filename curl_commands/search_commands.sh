#!/bin/bash

# API Base URL
BASE_URL="http://127.0.0.1:8000/api"

# Search Endpoints

echo "=== Testing Search Endpoints ==="

# 1. Search products by name
echo -e "\n1. Search products by name (query: 'chandelier'):"
curl -X GET "$BASE_URL/search/products?q=chandelier" \
  -H "Content-Type: application/json"

# 2. Search products by category ID
echo -e "\n\n2. Search products by category ID (ID: 1):"
curl -X GET "$BASE_URL/search/products?category_id=1" \
  -H "Content-Type: application/json"

# 3. Search products by color ID
echo -e "\n\n3. Search products by color ID (ID: 2):"
curl -X GET "$BASE_URL/search/products?color_id=2" \
  -H "Content-Type: application/json"

# 4. Search products by price range
echo -e "\n\n4. Search products by price range (min: 50, max: 200):"
curl -X GET "$BASE_URL/search/products?min_price=50&max_price=200" \
  -H "Content-Type: application/json"

# 5. Search products with multiple filters
echo -e "\n\n5. Search products with multiple filters (category: 1, min_price: 100):"
curl -X GET "$BASE_URL/search/products?category_id=1&min_price=100" \
  -H "Content-Type: application/json"

# 6. Search products with all filters
echo -e "\n\n6. Search products with all filters (query: 'led', category: 1, color: 2, min_price: 40, max_price: 150):"
curl -X GET "$BASE_URL/search/products?q=led&category_id=1&color_id=2&min_price=40&max_price=150" \
  -H "Content-Type: application/json"

# 7. Search products with non-existent query
echo -e "\n\n7. Search products with non-existent query (should return empty or not found):"
curl -X GET "$BASE_URL/search/products?q=nonexistentproduct" \
  -H "Content-Type: application/json"

# 8. Search products with non-existent category ID
echo -e "\n\n8. Search products with non-existent category ID (should return empty or not found):"
curl -X GET "$BASE_URL/search/products?category_id=999" \
  -H "Content-Type: application/json"

# 9. Search products with non-existent color ID
echo -e "\n\n9. Search products with non-existent color ID (should return empty or not found):"
curl -X GET "$BASE_URL/search/products?color_id=999" \
  -H "Content-Type: application/json"

# 10. Search products with impossible price range
echo -e "\n\n10. Search products with impossible price range (should return empty or not found):"
curl -X GET "$BASE_URL/search/products?min_price=1000&max_price=2000" \
  -H "Content-Type: application/json"

# 11. Search products with invalid price range (min > max)
echo -e "\n\n11. Search products with invalid price range (min > max, should handle gracefully):"
curl -X GET "$BASE_URL/search/products?min_price=200&max_price=100" \
  -H "Content-Type: application/json"

echo -e "\n\n=== Search Tests Complete ==="
