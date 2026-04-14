# Test Automation Project

This project contains test automation scripts for testing the following types of applications:

1. **RESTful API**  
2. **Web Application**

## Tools and Frameworks Used

- **[Playwright](https://playwright.dev/)**: A framework for browser automation.  
- **[Playwright BDD](https://vitalets.github.io/playwright-bdd/)**: BDD-style testing using Playwright.

---

## Test Cases

### 1. RESTful API Automation

**Objective:**  
Automate and validate the response of a GET request to the following API endpoint:  
`https://reqres.in/api/users/2`

**Steps:**  
1. Send a GET request to the endpoint.  
2. Validate the API response:
   - Status code: `200`
   - The response body contains expected data for user ID `2`.

---

### 2. Web Application Automation

**Objective:**  
Explore and test job listings on [StaffInc Jobs](https://jobs.staffinc.co/).

**Steps:**  
1. Navigate to the website: `https://jobs.staffinc.co/`.  
2. Use the refine search feature to filter job listings by location: `Bandung`.  
3. Validate that the filtered results display jobs specific to `Bandung`.  

---

## Installation and Setup

### Prerequisites
1. Node.js (v16 or later)
2. NPM or Yarn
3. A modern browser (e.g., Chromium, Firefox, or WebKit)

### Steps to Set Up the Project
1. Clone this repository:
```bash
git clone https://github.com/hanif-afianto/assignment-staffinc.git
cd assignment-staffinc
```

2. Install dependencies:
```bash
npm install
```

3. Ensure all required tools are installed:
- Playwright:
``` bash
npx playwright install
```
- Playwright BDD:
```bash
npm install playwright-bdd
```
## Running the Tests
1. Run API Test
Execute the API test script:
```bash
npm run test-web
```
2. Run Web Application Test
Execute the web application test script:
```bash
npm run test-api
```
3. Run cucumber report:
```bash
npm run report
```

## Additional Notes
- Playwright BDD is used to write tests in a Gherkin-style format for better readability and collaboration.
- Ensure the environment is properly set up before running the tests.

## Contributing
Contributions are welcome! Feel free to fork this repository and submit a pull request with your changes.


