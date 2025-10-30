#!/bin/bash

# API Base URL
BASE_URL="http://127.0.0.1:8000/api"

# Password Reset Endpoints

echo "=== Testing Password Reset Endpoints ==="

# 1. Request password reset with existing email
echo -e "\n1. Request password reset with existing email:"
curl -X POST "$BASE_URL/forget-password" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com"
  }'

# 2. Request password reset with non-existing email (should fail)
echo -e "\n\n2. Request password reset with non-existing email (should fail):"
curl -X POST "$BASE_URL/forget-password" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "nonexistent@example.com"
  }'

# 3. Request password reset with invalid email format (should fail)
echo -e "\n\n3. Request password reset with invalid email format (should fail):"
curl -X POST "$BASE_URL/forget-password" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "invalid-email"
  }'

# 4. Verify reset code with correct code
echo -e "\n\n4. Verify reset code with correct code:"
curl -X POST "$BASE_URL/verify-reset-code" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com",
    "reset_code": "123456"
  }'

# 5. Verify reset code with incorrect code (should fail)
echo -e "\n\n5. Verify reset code with incorrect code (should fail):"
curl -X POST "$BASE_URL/verify-reset-code" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com",
    "reset_code": "654321"
  }'

# 6. Verify reset code with invalid code format (should fail)
echo -e "\n\n6. Verify reset code with invalid code format (should fail):"
curl -X POST "$BASE_URL/verify-reset-code" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com",
    "reset_code": "123"
  }'

# 7. Reset password with valid data
echo -e "\n\n7. Reset password with valid data:"
curl -X POST "$BASE_URL/reset-password" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com",
    "reset_code": "123456",
    "new_password": "newsecurepassword123"
  }'

# 8. Reset password with short password (should fail)
echo -e "\n\n8. Reset password with short password (should fail):"
curl -X POST "$BASE_URL/reset-password" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com",
    "reset_code": "123456",
    "new_password": "123"
  }'

# 9. Reset password with invalid reset code (should fail)
echo -e "\n\n9. Reset password with invalid reset code (should fail):"
curl -X POST "$BASE_URL/reset-password" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testusder@example.com",
    "reset_code": "654321",
    "new_password": "newsecurepassword123"
  }'

echo -e "\n\n=== Password Reset Tests Complete ==="