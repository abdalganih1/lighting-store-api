# Laravel Lighting API Documentation

This document provides documentation for the Lighting API endpoints.

## Base URL
All API requests should be made to `http://localhost:8000/api/` (assuming default Laravel development server).

## Authentication
Some endpoints require authentication using Laravel Sanctum's API tokens. To authenticate, include the token in the `Authorization` header:

```
Authorization: Bearer {your-api-token}
```

## Endpoints

### Authentication

#### Register a new user
- **POST** `/api/register`
- **Description**: Register a new user account
- **Headers**: 
  - `Content-Type: application/json`
- **Body**:
  ```json
  {
    "name": "string",
    "email": "string",
    "password": "string"
  }
  ```
- **Responses**:
  - `201`: User registered successfully
  - `422`: Validation error

#### Login a user
- **POST** `/api/login`
- **Description**: Authenticate a user and return user data
- **Headers**: 
  - `Content-Type: application/json`
- **Body**:
  ```json
  {
    "email": "string",
    "password": "string"
  }
  ```
- **Responses**:
  - `200`: Login successful
  - `401`: Invalid credentials
  - `422`: Validation error

### Categories

#### Get all categories
- **GET** `/api/categories`
- **Description**: Retrieve a list of all categories
- **Headers**: 
  - `Content-Type: application/json`
- **Responses**:
  - `200`: Success
  - `404`: No categories found

#### Get a specific category
- **GET** `/api/categories/{id}`
- **Description**: Retrieve a specific category by ID
- **Headers**: 
  - `Content-Type: application/json`
- **Responses**:
  - `200`: Success
  - `404`: Category not found

### Products

#### Get all products
- **GET** `/api/products`
- **Description**: Retrieve a list of all products with optional pagination
- **Query Parameters**:
  - `limit` (optional, default: 10): Number of items per page
  - `offset` (optional, default: 0): Offset for pagination
- **Headers**: 
  - `Content-Type: application/json`
- **Responses**:
  - `200`: Success
  - `404`: No products found

#### Get a specific product
- **GET** `/api/products/{id}`
- **Description**: Retrieve a specific product by ID
- **Headers**: 
  - `Content-Type: application/json`
- **Responses**:
  - `200`: Success
  - `404`: Product not found

#### Get products by category
- **GET** `/api/products/category/{categoryId}`
- **Description**: Retrieve products belonging to a specific category
- **Headers**: 
  - `Content-Type: application/json`
- **Responses**:
  - `200`: Success
  - `404`: Category or products not found

### Bookings

#### Create a booking
- **POST** `/api/bookings`
- **Description**: Create a new booking for a user
- **Headers**: 
  - `Content-Type: application/json`
  - `Authorization: Bearer {token}`
- **Body**:
  ```json
  {
    "user_id": "integer",
    "products": [
      {
        "product_id": "integer",
        "quantity": "integer"
      }
    ]
  }
  ```
- **Responses**:
  - `201`: Booking created successfully
  - `400`: Validation error
  - `401`: Unauthorized

#### Get user bookings
- **GET** `/api/user-bookings/{userId}`
- **Description**: Retrieve bookings for a specific user
- **Headers**: 
  - `Content-Type: application/json`
- **Responses**:
  - `200`: Success
  - `404`: User or bookings not found

## Error Responses

All error responses follow this format:
```json
{
  "success": false,
  "message": "Error description"
}
```

For validation errors, an additional "errors" field will be included:
```json
{
  "success": false,
  "message": "Validation error",
  "errors": {
    "field_name": ["Error message 1", "Error message 2"]
  }
}
```