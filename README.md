#  Home Test API – Automated API Testing with Karate

## Description
This project contains automated API tests developed using Karate DSL as part of a technical assessment.
The purpose of the project is to validate the behavior of a REST API that manages menu inventory items.
The test suite covers GET and POST operations, including positive and negative scenarios, response structure validation, status code verification, and idempotent execution to allow multiple test runs without corrupting the dataset.
The project is implemented as a Maven project using Java 17 and JUnit 5.

## Project Structure
```
home-test-api
├── pom.xml
├── README.md
└── src
    └── test
        ├── java
        │   └── runner
        │       └── TestRunner.java
        └── resources
            ├── features
            │   └── menu.feature
            └── karate-config.js
                
```
## Getting Started
### Dependencies

Before running the project, ensure the following are installed:
* Java 17
* Maven
* Docker

NOTE: The API under test runs inside a Docker container.

### Installing

1. Clone or download this repository.
2. Navigate to the root folder (where the pom.xml file is located).
3. Pull the Docker image that contains the API:
```
docker pull automaticbytes/demo-app
```
4. Run the Docker container:
```
docker run -p 3100:3100 automaticbytes/demo-app
```
5. Verify that the API is running by opening in a browser:

   http://localhost:3100/api/inventory

NOTE: No additional file modifications are required.

### Executing program
To execute the automated tests:
1. Open a terminal in the root project directory.
2. Run:
```
mvn clean test
```
After execution, the Karate HTML reports can be found at:
```
target/karate-reports/karate-summary.html
```
The test suite is implemented in a single feature file and includes:
  1. Get all menu items and validate structure and minimum number of elements.
  2. Filter item by id and validate expected data.
  3. Add item for non-existent id (idempotent execution).
  4. Add item for existing id and validate error response.
  5. Add item with missing information and validate error message.
  6. Validate that the added item is present in the inventory.

## Help
### Common issues:
* Ensure Docker is running before executing the tests.
* Verify that port 3100 is not being used by another application.
* Confirm the API is accessible at:

  http://localhost:3100/api/inventory

NOTE: If the API is not running, the tests will fail due to connection errors.

## Author:
### Federico Alan Pereira

* GitHub: https://github.com/fpereira1987

### Version History 0.1
* Initial implementation
* GET and POST scenarios implemented
* Idempotent test execution
* Karate reporting enabled

## License

This project is provided for technical assessment purposes.

## Acknowledgments
* Karate DSL documentation
* Maven project structure guidelines
* Docker for containerized API execution