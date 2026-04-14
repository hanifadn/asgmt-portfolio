# Ideku Technical Test QA — OrangeHRM automation (Playwright)

This repository is part of the **Technical Test QA** for **PT. Ide Inovasi Nusantara (Ideku)**. It implements the **web automation** portion of the assessment using **Playwright**, **TypeScript**, and a **Page Object Model (POM)** layout for the public **OrangeHRM** demo.

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/Technical Test QA.pdf`](./docs/Technical%20Test%20QA.pdf) | Official Ideku technical test brief (all tasks and instructions). |
| [`docs/Technical Test QA Ideku - Hanif Afianto Dwi Nugroho.pdf`](./docs/Technical%20Test%20QA%20Ideku%20-%20Hanif%20Afianto%20Dwi%20Nugroho.pdf) | Submitted written answers and supporting work (theory, API test cases, bug reporting, JSON interpretation, etc.). |

**Employer (from the official brief):** PT. Ide Inovasi Nusantara — [ideku.id](https://www.ideku.id)

---

## Table of contents

- [Ideku Technical Test QA — OrangeHRM automation (Playwright)](#ideku-technical-test-qa--orangehrm-automation-playwright)
  - [Documentation](#documentation)
  - [Table of contents](#table-of-contents)
  - [Assessment overview (from the official PDF)](#assessment-overview-from-the-official-pdf)
  - [What this repository contains](#what-this-repository-contains)
  - [Technologies](#technologies)
  - [Project structure](#project-structure)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Test details](#test-details)
  - [How to run tests](#how-to-run-tests)
  - [Configuration](#configuration)
  - [Author](#author)

---

## Assessment overview (from the official PDF)

The brief **`Technical Test QA.pdf`** defines **10 parts**, including:

1. **Theory** — Differences between **functional** and **non-functional** testing.
2. **Theory** — **Priority vs severity** (e.g. high priority / low severity vs medium priority / critical severity — which bug to fix first, with reasoning).
3. **API testing (reqres.in)** — Documented test cases (steps, expected results, positive and negative cases, coverage/complexity).
4. **Web automation** — Automate against **OrangeHRM** (`https://opensource-demo.orangehrmlive.com/web/index.php/auth/login`), language of choice, **public repo**, **clear README** (including how to run), runnable by others, clear structure.
5. **Bug report** — From a given display; clear title, steps, expected behaviour, **severity**, and accessible links.
6. **JSON interpretation** — Information inferred from a sample **200 OK** response (Idepage/theme payload).
7. **JSON interpretation** — Information inferred from a sample **200 OK** response (product/catalogue-style payload).
8. **Error handling** — Meaning of a **422** error payload (`SKU_NAME_ALREADY_EXITS` / similar) and how users can avoid it.
9. **Error handling** — Meaning of a **400** error payload (category cannot be deleted while products exist) and how users can avoid it.
10. **Process** — How you **report bugs** to the team for issues in your application environment.

Written responses and non-code deliverables for items **1–3, 5–10** are documented in **`Technical Test QA Ideku - Hanif Afianto Dwi Nugroho.pdf`**. **This Git repository** focuses on **item 4** (OrangeHRM automation).

---

## What this repository contains

- **Playwright** end-to-end test(s) for the OrangeHRM **login** flow using **POM** (`pages/`, `tests/`).
- Instructions below so others can **install dependencies**, install browsers, and **run tests** locally.

---

## Technologies

- **Playwright** — Cross-browser automation (Chromium, Firefox, WebKit).
- **TypeScript** — Typed tests and page objects.
- **POM (Page Object Model)** — Locators and page actions separated from test specs.

---

## Project structure

```text
.
├── docs/                      # Official brief + submitted answer PDFs
├── pages/
│   └── LoginPage.ts           # Login page object
├── tests/
│   └── login.test.ts          # Login scenario
├── playwright.config.ts
├── package.json
└── README.md
```

---

## Prerequisites

- **Node.js** (v16 or newer recommended) — [nodejs.org](https://nodejs.org/)
- **npm** (comes with Node.js)

---

## Installation

1. **Clone** this repository and enter the project directory (folder name may be `ideku`, `2024/ideku`, etc., depending on how you organize your machine):

   ```bash
   git clone https://github.com/hanifadn/asgmt-portfolio/2024/ideku.git
   cd ideku-TechnicalTest
   ```

2. **Install dependencies:**

   ```bash
   npm install
   ```

3. **Install Playwright browsers:**

   ```bash
   npx playwright install
   ```

---

## Test details

Target application: **OrangeHRM** demo.

- **URL:** `https://opensource-demo.orangehrmlive.com/web/index.php/auth/login`
- **Credentials (demo):** Username `Admin`, password `admin123`

The test drives the **login** flow and asserts success (for example via URL or another stable post-login signal — align assertions with the live app if the UI changes).

---

## How to run tests

**Run all tests:**

```bash
npx playwright test
```

**Run a specific file:**

```bash
npx playwright test tests/login.test.ts
```

**Headless vs headed** depends on `playwright.config.ts` and CLI flags; for example:

```bash
npx playwright test --headed
```

**Open the HTML report** after a run:

```bash
npx playwright show-report
```

---

## Configuration

Adjust **`playwright.config.ts`** for base URL, browsers, timeouts, headless mode, and reporters. Keep the **base URL** consistent with the OrangeHRM demo if you change environments.

---

## Author

- **Hanif Afianto Dwi Nugroho** — [github.com/hanifadn](https://github.com/hanifadn)
