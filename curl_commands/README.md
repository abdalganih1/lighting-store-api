# API Curl Commands

This folder contains curl commands for testing all API endpoints defined in the Swagger documentation.

## Endpoint Categories:
- Authentication
- Password Reset  
- Categories
- Products
- Search
- Bookings

Each category has its own shell script file with corresponding curl commands.

## How to Use

### Prerequisites
- Make sure your Laravel API server is running on `http://127.0.0.1:8000`
- If your server is running on a different URL, update the `BASE_URL` variable in each script

### Running Individual Test Scripts
To run tests for a specific endpoint category, execute the corresponding script:

```bash
# Authentication tests
./auth_commands.sh

# Password reset tests
./password_reset_commands.sh

# Categories tests
./categories_commands.sh

# Products tests
./products_commands.sh

# Search tests
./search_commands.sh

# Bookings tests
./bookings_commands.sh
```

### Running All Tests
To run all test scripts and save the results:

```bash
# Make the master script executable
chmod +x run_all_tests.sh

# Run all tests
./run_all_tests.sh
```

This will:
1. Create a `test_results` directory
2. Create a timestamped subdirectory for the current test run
3. Execute all test scripts
4. Save the output of each script to a separate file
5. Create a summary file with information about the test run

### Understanding the Test Output
Each test script includes:
- Successful API calls
- Error cases (invalid inputs, missing parameters, etc.)
- Authentication tests (where applicable)

The output will show the HTTP response from each API call, making it easy to verify that the endpoints are working as expected.

### Customizing the Tests
You can modify the test scripts to:
- Change test data
- Add additional test cases
- Test with different user credentials
- Test edge cases specific to your application

## Test Data
The scripts use the following test user:
- Email: john.doe.unique@example.com
- Password: newsecurepassword123

This user is created during the authentication tests, and the password is updated during the password reset tests.

## Notes
- The scripts that require authentication first obtain a JWT token by logging in
- The token is then used in the Authorization header for protected endpoints
- Error cases are included to test validation and error handling
- The scripts assume the API is running on the default Laravel development server
