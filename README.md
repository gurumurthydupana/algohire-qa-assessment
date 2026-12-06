# AlgoHire – QA Engineer Take-Home Assessment

**Candidate:** Gurumurthy Dupana

## Project Overview

This assessment evaluates the functionality, usability, reliability, API behaviour and data integrity of a hotel booking application.

## Testing Scope

- Product understanding and risk analysis
- Exploratory website testing
- Functional, negative and boundary testing
- REST API testing using Postman
- SQL data verification using PostgreSQL
- Defect reporting and QA strategy

## Test Environment

- Operating System: Windows
- Browser: Google Chrome
- API Testing: Postman
- Database Testing: PostgreSQL / DB Fiddle
- Website: https://automationintesting.online/
- API: https://restful-booker.herokuapp.com/

## Repository Structure

| Deliverable | Location |
|---|---|
| Product understanding | report/part1-product-understanding.md |
| Exploratory testing | report/part2-exploratory-testing.md |
| Combined QA report | report/report.pdf |
| Test cases | test-cases/test-cases.csv |
| Postman collection | api/collection.json |
| SQL queries | sql/queries.sql |
| Testing evidence | evidence/screenshots/ |
| Environment details | evidence/environment.md |

## Testing Highlights

- 24 Postman API requests designed.
- Eight-request chained API workflow executed successfully.
- All 30 chained workflow assertions passed.
- 18 SQL data audit queries executed.
- Booking date validation, pricing, authentication and data integrity investigated.

## Running the API Tests

1. Import api/collection.json into Postman.
2. Configure the required demo authentication variables locally.
3. Select requests 01–08 in Collection Runner.
4. Run the chained workflow and review the assertions.

The application uses a shared testing environment. Results may vary due to resets and concurrent activity.

## SQL Execution

[View DB Fiddle](https://dbfiddle.uk/0j-Mjr8Z)

## Walkthrough Video

[Watch Loom Demonstration](https://www.loom.com/share/34b775ffb21e48b8a12900d425f9f3c0)

Duration: 1 minute 33 seconds.

The video demonstrates the chained API workflow and reproduces the reversed booking dates defect.

## AI Tool Usage

ChatGPT assisted with test planning, SQL query preparation, assertion design and documentation. Tests were manually executed using Chrome, Postman and DB Fiddle, and findings were checked against observed responses and screenshots.

## Limitations

Shared environment resets affected some persistence checks. Inconclusive observations are distinguished from confirmed defects. Only synthetic test data was used.