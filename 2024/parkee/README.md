# PARKEE Technical Test — Web Automation

Robot Framework UI automation for the **OrangeHRM** public demo, submitted as the **PARKEE Technical Test**. The original instructions are stored in **`docs/`**:

- [`docs/PARKEE Technical Test - Web Automation.pdf`](./docs/PARKEE%20Technical%20Test%20-%20Web%20Automation.pdf)

**Demo URL:** [https://opensource-demo.orangehrmlive.com/web/index.php/auth/login](https://opensource-demo.orangehrmlive.com/web/index.php/auth/login)

## Table of contents

- [Documentation](#documentation)
- [What the brief asks for](#what-the-brief-asks-for)
- [Repository layout](#repository-layout)
- [Prerequisites](#prerequisites)
- [How to run](#how-to-run)
- [Notes](#notes)

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/PARKEE Technical Test - Web Automation.pdf`](./docs/PARKEE%20Technical%20Test%20-%20Web%20Automation.pdf) | Official brief: library requirement, scenarios, submission rules |

---

## What the brief asks for

From the PDF:

1. **Python library** — Generate a **random username** in the form `name` + **three digits** (example: `robot012`). Implemented in [`resources/lib/utils.py`](./resources/lib/utils.py) as `generate_username()` (Robot keyword: **Generate Username**). A **Generate Password** helper is also provided for the user-creation flow.

2. **Scenario A — Admin**
   - Log in as **Admin**.
   - Under **Admin**, add a **new user** with **Admin** role and **Enabled** status, using the generated username.
   - **Verify successful save** (assertions after search / page content).

3. **Scenario B — New user**
   - Log in as the **user created in scenario A**.
   - **Admin → Job → Pay Grades**: add a new **Pay Grade** and attach **USD** in currencies.
   - **Verify successful save** (e.g. page contains **USD**).

**Rules (from the PDF):** submit within the requested timeline; when done, send the **GitHub repository URL** to HR.

---

## Repository layout

| Path | Purpose |
|------|---------|
| [`docs/`](./docs/) | Assessment PDF (`PARKEE Technical Test - Web Automation.pdf`) |
| [`data/TestData.py`](./data/TestData.py) | `BASE_URL`, default Admin credentials for the demo |
| [`resources/common/keyword_common.resource`](./resources/common/keyword_common.resource) | Browser setup/teardown, **Navigate to Landing Page** |
| [`resources/lib/utils.py`](./resources/lib/utils.py) | Random username/password helpers |
| [`resources/module/landing-page/`](./resources/module/landing-page/) | Login, logout, open Admin |
| [`resources/module/add-user-page/`](./resources/module/add-user-page/) | Add-user steps and locators (`objectmaps_*.resource`) |
| [`resources/module/pay-grades-page/`](./resources/module/pay-grades-page/) | Pay Grades + USD currency steps and locators |
| [`tests/technical-test.robot`](./tests/technical-test.robot) | End-to-end test covering scenarios A and B |

Module folders use **kebab-case** (`landing-page`, `add-user-page`, `pay-grades-page`).

---

## Prerequisites

- Python 3.x  
- [Robot Framework](https://robotframework.org/)  
- [SeleniumLibrary](https://github.com/robotframework/SeleniumLibrary)  
- Chrome / ChromeDriver (or adjust browser in `keyword_common.resource`)

Install example:

```bash
pip install robotframework robotframework-seleniumlibrary
```

---

## How to run

From the repository root (`asg-parkee`):

```bash
robot tests/technical-test.robot
```

Useful options:

```bash
robot -d results tests/technical-test.robot
robot --include Parkee tests/technical-test.robot
```

---

## Notes

- The demo site and UI selectors can change; if a run fails, update the `objectmaps_*.resource` locators under each module folder.
- Default credentials in `data/TestData.py` match the public OrangeHRM demo (**Admin** / **admin123**).
