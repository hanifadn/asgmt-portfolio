# QA Engineer L2 Test Assessment

This folder contains work for the **QA Engineer Test Assessment** (practical and technical skills). The authoritative brief lives in **`docs/`**:

- [`docs/QA Engineer L2 Test Assessment.pdf`](./docs/QA%20Engineer%20L2%20Test%20Assessment.pdf)

The technical portion splits into **Question 1** (API) and **Question 2** (UI automation), as reflected below.

## Table of contents

- [Documentation](#documentation)
- [Practical skills (brief summary)](#practical-skills-brief-summary)
- [Question 1 — API assessment](#question-1--api-assessment)
  - [1. Get users from page 3](#1-get-users-from-page-3)
  - [2. Get single user with ID 10](#2-get-single-user-with-id-10)
  - [3. Register — successful](#3-register--successful)
  - [4. Register — failed](#4-register--failed)
- [Question 2 — UI automation (Robot Framework)](#question-2--ui-automation-robot-framework)
  - [Environment and test data](#environment-and-test-data)
  - [Scenarios and implementation files](#scenarios-and-implementation-files)
  - [Project layout (`question-2/`)](#project-layout-question-2)
  - [Tags](#tags)
  - [How to run](#how-to-run)
- [Submission format (from the brief)](#submission-format-from-the-brief)
- [References](#references)

---

## Documentation

| Path | Description |
|------|-------------|
| [`docs/QA Engineer L2 Test Assessment.pdf`](./docs/QA%20Engineer%20L2%20Test%20Assessment.pdf) | Full brief: cart / PDP practical tasks, Reqres API scenarios, OrangeHRM automation scenarios, submission format |

---

## Practical skills (brief summary)

The PDF also asks for **manual / analytical** deliverables (typically Excel or Google Sheets):

| Item | Ask |
|------|-----|
| **Cart page** | Write as many detailed test cases as you can for the Cart Page. |
| **Product Detail Page** | As QA lead, break down acceptance criteria for a digital-menu PDP: what to test, including **negative** cases (navigation from home, search, related products; image, name, price, similar products; quantity +/-; add to cart → cart page; same behaviors in the related-product section). |

Those are separate from Question 1 and Question 2 below.

---

## Question 1 — API assessment

**Source:** [reqres.in](https://reqres.in/) — use the **classic** sample REST API documented on the site (paths under `https://reqres.in/api/`).

**Task:** Create **scenarios** (and, in practice, usually concrete requests plus expected outcomes) for the following four cases.

### 1. Get users from page 3

| Aspect | Detail |
|--------|--------|
| **Intent** | Verify listing users with pagination returns the third page of results. |
| **HTTP** | `GET` |
| **URL** | `https://reqres.in/api/users?page=3` |
| **Typical checks** | Status `200`; JSON body includes `page` = `3`, `data` array, `per_page`, `total`, etc.; each user object has fields such as `id`, `email`, `first_name`, `last_name`, `avatar` (per ReqRes schema). |

### 2. Get single user with ID 10

| Aspect | Detail |
|--------|--------|
| **Intent** | Retrieve one user by id. |
| **HTTP** | `GET` |
| **URL** | `https://reqres.in/api/users/10` |
| **Typical checks** | Status `200`; body includes `data` with `id` = `10` and user fields. |

*(ReqRes also documents `GET /api/users/23` for a user that does not exist — useful for a negative single-user scenario if you extend beyond the brief.)*

### 3. Register — successful

| Aspect | Detail |
|--------|--------|
| **Intent** | Successful registration returns a token (and id in the sample API). |
| **HTTP** | `POST` |
| **URL** | `https://reqres.in/api/register` |
| **Body (example)** | JSON with valid `email` and `password` per ReqRes docs (e.g. values that the mock API accepts). |
| **Typical checks** | Status `200`; response contains `id` and `token`. |

### 4. Register — failed

| Aspect | Detail |
|--------|--------|
| **Intent** | Registration fails when required input is missing or invalid. |
| **HTTP** | `POST` |
| **URL** | `https://reqres.in/api/register` |
| **Body (example)** | e.g. `email` only, or empty `password` — per ReqRes, missing password triggers an error response. |
| **Typical checks** | Status `400`; body contains an `error` message. |

**Deliverable ideas:** Postman collection, REST Assured / Pytest / similar scripts, or a structured test-spec document with the table above expanded into steps and assertions.

**In this repository:** API-related files can live under **`question-1/`** (e.g. spreadsheets, collections, or code). There is a sample workbook: `question-1/Technical Skills Assessment.xlsx`.

---

## Question 2 — UI automation (Robot Framework)

**Source:** [OrangeHRM demo — login](https://opensource-demo.orangehrmlive.com/web/index.php/auth/login).

**Task:** Automate the six scenarios below using **Robot Framework** or **Cucumber**. This repo implements them with **Robot Framework** and **SeleniumLibrary** under **`question-2/`**.

### Environment and test data

| Item | Value |
|------|--------|
| **Base URL** | `https://opensource-demo.orangehrmlive.com/web/index.php/auth/login` (see `question-2/resources/page-object/test-data/TestData.py`) |
| **Demo credentials** | Username `Admin`, password `admin123` |
| **Browser** | Chrome (`Common.resource` opens Chrome with Selenium) |
| **Timeouts** | Selenium timeout set to 30 seconds in `Begin Web Test` |

### Scenarios and implementation files

| # | Scenario | Test file | Flow (high level) |
|---|----------|-----------|-------------------|
| 1 | **Login and logout** | `question-2/tests/LoginLogout.robot` | Open app → login → logout. |
| 2 | **Apply leave** | `question-2/tests/ApplyLeave.robot` | Login → **Leave → Apply** → choose leave type, dates (`TestData.py`) → **Apply**. |
| 3 | **Cancel leave** | `question-2/tests/CancelLeave.robot` | Apply a leave, then **Leave → My Leave** → cancel the pending request (confirm dialog if shown). |
| 4 | **Update personal details** | `question-2/tests/UpdatePersonalDetail.robot` | Login → My Info → set first name (e.g. `HANIF TEST`) → save. |
| 5 | **Update contact details** | `question-2/tests/UpdateContactDetail.robot` | Login → My Info → **Contact Details**: set **Work Email** (`TestData.py` / locators) → save. |
| 6 | **Add job title** | `question-2/tests/AddJobTitle.robot` | Login → Admin → Users → Job → Job Titles → open form → fill job title. |

### Project layout (`question-2/`)

```
question-2/
├── tests/                           # *.robot — one file per main scenario
└── resources/
    ├── custom-lib/
    │   └── utility.py
    └── page-object/
        ├── locator/
        │   └── Locators.py          # XPath strings shared by keywords/tests
        ├── test-data/
        │   └── TestData.py          # URL, credentials, leave type id, etc.
        └── keyword-defination-files/
            ├── Common.resource
            ├── LogInPage.resource
            ├── LandingPage.resource
            ├── HomePage.resource
            ├── LeaveViewPage.resource
            ├── AddLeaveEntitlementPage.resource
            ├── ViewSystemUsersPage.resource
            └── ViewJobTitleList.resource
```

**Pattern:** Each `.robot` file imports `Common.resource` for `Begin Web Test` / `End Web Test`, then page `.resource` files for keywords. Locators live in `Locators.py`; variables such as `${UserName}` come from `TestData.py` via resource imports.

### Tags

Some tests use tags such as `Login and Logout` for filtering runs.

### How to run

Install [Robot Framework](https://robotframework.org/) and [SeleniumLibrary](https://github.com/robotframework/SeleniumLibrary), and ensure a **ChromeDriver** (or compatible WebDriver) is on your `PATH` or managed by Selenium 4.

From the `question-2` directory:

```bash
cd question-2
robot tests/
```

Single file:

```bash
robot tests/LoginLogout.robot
```

By tag:

```bash
robot --include "Login and Logout" tests/
```

---

## Submission format (from the brief)

| Part | Format |
|------|--------|
| Practical assessment (cart, PDP) | Test cases / test plans as **Excel** or **Google Spreadsheet** links |
| Technical assessment (Question 1 API + Question 2 automation) | **Repository link** for automation tests (this repo can hold `question-2`; add `question-1` artifacts as needed) |

---

## References

- Original assessment (also under **`docs/`**): [`docs/QA Engineer L2 Test Assessment.pdf`](./docs/QA%20Engineer%20L2%20Test%20Assessment.pdf)  
- API practice: [https://reqres.in/](https://reqres.in/)  
- UI automation target: [https://opensource-demo.orangehrmlive.com/](https://opensource-demo.orangehrmlive.com/web/index.php/auth/login)
