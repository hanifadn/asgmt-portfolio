# Infokes — Online Assessment (Quality Assurance) & OpenMRS automation

This repository contains **Playwright** automation for **OpenMRS** (login, patient registration, patient search) using **TypeScript**, **POM**, and **CSV** test data. The **official assessment** (theory, Postman API cases, rules) is documented in the spreadsheet below.

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/Online Assesment - Quality Assurance - Hanif Afianto Dwi Nugroho.xlsx`](./docs/Online%20Assesment%20-%20Quality%20Assurance%20-%20Hanif%20Afianto%20Dwi%20Nugroho.xlsx) | Full **Online Assessment**: instructions, **Soal 1–2** (written), **Postman** test cases for Infokes API, answer metadata |

---

## Table of contents

- [Rules & instructions (from the assessment)](#rules--instructions-from-the-assessment)
- [Written / analytical parts](#written--analytical-parts)
- [API test design (Postman)](#api-test-design-postman)
- [This repository (Playwright + OpenMRS)](#this-repository-playwright--openmrs)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Setup & run](#setup--run)
- [Reporting](#reporting)

---

## Rules & instructions (from the assessment)

- Record **date and time** of work on the answer sheet.
- **No cheating** — no browsing, books, or external references during the test.
- The material is **confidential** — do not copy, photograph, or distribute without permission.
- For header values such as **`x-username`** and **`x-token`**, use **masked** values (e.g. `xxxxxx`) where real credentials are not provided.
- **Format** for test cases: adapt as needed (title, test data, expected result, actual result, etc.).
- **Grading** emphasises thinking, **decision rationale**, and solution quality; generic or overly theoretical answers score lower.

---

## Written / analytical parts

### Soal 1 — Fundamental QA & quality judgment (case study)

Context: you are the **only QA** in a small **B2C** team (3 backend, 2 frontend, 1 PM), **no automation**, **7-day** release, **dev/staging** often out of sync, **regressions** PM wants **main features** first; minor bugs can wait.

**Release scope:** (1) Login & Logout, (2) Edit Profile, (3) Reset Password.

**Answer tasks:**

1. **Testing scope** — which features get **deep** vs **minimal** testing and why.  
2. **Prioritisation** — if you only have **one effective day** of testing, order of priority and why.  
3. **Conflict handling** — developer says behaviour is **expected** but you disagree on **user impact**; concrete steps.  
4. **Quality risk** — **two** biggest risks if you ship anyway; what you **escalate** vs **accept**.

### Soal 2 — Automation UI & test engineering judgment

Context: flaky UI automation, **CI** unreliable, **minimal docs**.

- **Part A:** **Three** main causes of **flaky** UI automation; which you see most in practice and why.  
- **Part B:** Pick **one** flow: **Login**, **Update Profile**, or **Submit form**. Then either **(1)** pseudocode (steps, waiting, assertions, locators) or **(2)** **real automation** (any framework; should show conditional waits, clear assertions, maintainable structure).  
- **Part C:** Test **fails in CI** but **passes locally** — investigation order, data to collect, **developer** communication, criteria to **fix / disable / remove** the test.

**Output:** Markdown or PDF; if you submit real code, include a **GitHub** link. **Code is not required** to pass Soal 2; emphasis is on **reasoning** and decisions.

---

## API test design (Postman)

The spreadsheet defines **manual/API test cases** for:

- **Endpoint:** `POST https://api.infokes.id/v1/postPendaftaran`  
- **Tool:** **Postman**  
- **Coverage:** positive and negative cases, headers (`x-username`, `x-token`), JSON body fields (`nama`, `nik`, `asuransi`, `no_asuransi`, `kodepoli`, `tanggalperiksa`), validation, auth errors, malformed JSON, etc. (**TC001** through **TC044** and related notes in the workbook).

> **This Git repo** does not replace those Postman collections; it hosts the **Playwright** OpenMRS project referenced alongside the assessment.

---

## This repository (Playwright + OpenMRS)

Implements **automated UI tests** with **Playwright** against **OpenMRS** flows (see `src/tests/`), following a **page object** layout and **CSV**-driven data where applicable.

---

## Tech stack

- **Playwright** — browser automation  
- **TypeScript** — language  
- **papaparse** — CSV parsing for test data  

---

## Project structure

```text
.
├── docs/                          # Assessment workbook (XLSX)
├── src/
│   ├── data/                      # e.g. patientSearchData.csv
│   ├── locators/
│   ├── pages/
│   │   ├── auth/
│   │   ├── base/
│   │   └── patient/
│   ├── tests/
│   │   ├── auth/
│   │   └── patient/
│   └── utils/                     # csvReader, auth utils
├── reports/                       # Playwright / HTML reports
├── playwright.config.ts
├── package.json
├── tsconfig.json
└── README.md
```

---

## Setup & run

1. **Clone** and enter the project:

   ```bash
   git clone https://github.com/hanifadn/automation-openrms.git
   cd automation-openrms
   ```

2. **Install**

   ```bash
   npm install
   ```

3. **Run tests**

   ```bash
   npx playwright test
   ```

4. **Open report**

   ```bash
   npx playwright show-report
   ```

---

## Reporting

- Playwright **HTML** reports (and traces under `reports/` as configured).  
- Extend with **Allure** or other reporters if you add them to `package.json` / CI.

---

## Submission (from assessment context)

- **Private** GitHub repository **Automation-openRMS** (or equivalent), invite **`rizkia.miftah@infokes.co.id`** as specified in the original instructions.  
- Align the **answer sheet** (XLSX) with the **date/time** and any **repo link** required for Soal 2.
