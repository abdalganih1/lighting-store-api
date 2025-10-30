#!/bin/bash

# API Base URL
BASE_URL="http://127.0.0.1:8000/api"

# Authentication Endpoints

echo "=== Testing Authentication Endpoints ==="

# 1. Register a new user
echo -e "\n1. Register a new user:"
curl -X POST "$BASE_URL/register" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john.doe.unique@example.com",
    "password": "securepassword123"
  }'

# 2. Register with existing email (should fail)
echo -e "\n\n2. Register with existing email (should fail):"
curl -X POST "$BASE_URL/register" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Jane Doe",
    "email": "john.doe.unique@example.com",
    "password": "anotherpassword"
  }'

# 3. Register with short password (should fail)
echo -e "\n\n3. Register with short password (should fail):"
curl -X POST "$BASE_URL/register" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Test User",
    "email": "test.user@example.com",
    "password": "123"
  }'

# 4. Login with correct credentials
echo -e "\n\n4. Login with correct credentials:"
curl -X POST "$BASE_URL/login" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "email": "john.doe.unique@example.com",
    "password": "securepassword123"
  }'

# 5. Login with incorrect password (should fail)
echo -e "\n\n5. Login with incorrect password (should fail):"
curl -X POST "$BASE_URL/login" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "email": "john.doe.unique@example.com",
    "password": "wrongpassword"
  }'

# 6. Login with non-existent email (should fail)
echo -e "\n\n6. Login with non-existent email (should fail):"
curl -X POST "$BASE_URL/login" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "email": "nonexistent@example.com",
    "password": "password123"
  }'

echo -e "\n\n=== Authentication Tests Complete ==="
