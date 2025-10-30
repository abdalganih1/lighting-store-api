# Lighting Store API

This repository contains the backend API for the Lighting Store, a comprehensive e-commerce platform. The API is built with Laravel and provides a full suite of features for managing products, categories, user bookings, and authentication.

## Current Status & Features

The API is fully functional and includes the following features:

-   **Authentication**: Secure user registration, login, and logout using Laravel Sanctum.
-   **Password Reset**: Complete flow for users to request, verify, and reset their passwords.
-   **Category Management**: Full CRUD (Create, Read, Update, Delete) operations for product categories.
-   **Product Management**: Full CRUD operations for products.
-   **Advanced Image Handling**: Product images can be added in two ways:
    1.  By providing an external image URL.
    2.  By uploading an image file directly to the server.
-   **Booking System**: Users can create bookings containing multiple products.
-   **Search Functionality**: Advanced search endpoint to filter products by name, category, color, and price range.
-   **API Documentation**: Comprehensive and interactive API documentation powered by Swagger (OpenAPI).
-   **Testing Suite**: A collection of cURL scripts is available to test all major API endpoints.

## Setup and Installation

To run the API on your local development machine, please follow these steps:

1.  **Clone the repository** (if you haven't already).

2.  **Navigate to the project directory**:
    ```bash
    cd laravel-api
    ```

3.  **Install Dependencies & Configure**:
    Run the custom `setup` script which installs Composer dependencies, creates your `.env` file, generates an application key, and runs database migrations.
    ```bash
    composer run setup
    ```
    *Note: You may need to manually create a MySQL database named `laravel_api` and configure your database credentials in the `.env` file before running the setup.*

4.  **Link Storage**:
    To make uploaded images publicly accessible, run this command once.
    ```bash
    php artisan storage:link
    ```

5.  **Run the Development Server**:
    This command starts the Laravel development server and the queue listener.
    ```bash
    composer run dev
    ```
    The API will be available at `http://127.0.0.1:8000`.

## API Documentation

The API is fully documented using Swagger. Once the development server is running, you can access the interactive documentation at:

[/api/documentation](/api/documentation)

## Testing

A complete set of cURL scripts is provided to test the functionality of all API endpoints.

1.  **Navigate to the scripts directory**:
    ```bash
    cd curl_commands
    ```

2.  **Run all tests**:
    ```bash
    bash run_all_tests.sh
    ```
    This will execute all test scripts and save the output logs in the `test_results` directory.

## Future Steps

While the core functionality is complete, the following improvements are planned for the future:

-   **Role-Based Access Control (RBAC)**: Implement admin and user roles to restrict access to administrative endpoints (e.g., creating/updating products and categories).
-   **Payment Gateway Integration**: Integrate a payment provider like Stripe or PayPal to handle payments for bookings.
-   **Deployment Documentation**: Create a guide for deploying the API to a production environment using tools like Docker and Nginx.
-   **Refine Image Validation**: Ensure image upload validation works across all server environments by confirming necessary PHP extensions (like `fileinfo`) are enabled.
-   **Real-time Notifications**: Add real-time features, possibly using WebSockets, to notify users about the status of their bookings.
-   **Enhanced Search**: Integrate a more powerful search solution like Elasticsearch for faster and more complex product queries.