# Staffinc SDET Challenges

Automation and manual-test deliverables for the **Staffinc SDET** take-home. The official brief is in [`docs/SDET Test Case - Staffinc.pdf`](./docs/SDET%20Test%20Case%20-%20Staffinc.pdf).

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/SDET Test Case - Staffinc.pdf`](./docs/SDET%20Test%20Case%20-%20Staffinc.pdf) | Full challenge: rules, QA Basic (Gherkin), automation (API + web), evaluation criteria |

---

## Table of contents

- [Context and rules (from the brief)](#context-and-rules-from-the-brief)
- [Problem statement](#problem-statement)
- [Deliverables in this repository](#deliverables-in-this-repository)
- [Tech stack (automation)](#tech-stack-automation)
- [Learning focus](#learning-focus)

---

## Context and rules (from the brief)

- **Goal:** Demonstrate typical SDET work at Staffinc with a focused exercise.
- **Time:** **12 hours** to implement.
- **Repository:** **Private** GitHub repo only — **do not** publish a public repo with this challenge.
- **Reviewers:** Invite Staffinc members: `fauzi@staffinc.co`, `rifan@staffinc.co`, `firyal@staffinc.co`.
- **Process:** Open a **Merge Request** into `main` / `master` when finished.
- **README:** Required — explain how to run the project.
- **Non-automation work:** Include it in the repository (any text format).
- **Questions:** Contact `rifan@staffinc.co` or `fauzi@staffinc.co`.

---

## Problem statement

### QA Basic (non-automation)

Create **5 possible edge test cases** for **[https://staffinc.co/](https://staffinc.co/)**, preferably using **Gherkin** syntax for scenarios.

### Test automation

1. **RESTful API**  
   - Automate **GET** for `https://reqres.in/api/users/2`.  
   - Validate the response (e.g. status **200** and correct body for user id `2`).

2. **Web application**  
   - Explore **[https://jobs.staffinc.co/](https://jobs.staffinc.co/)**.  
   - Filter job listings by location **Bandung**.  
   - Confirm that search results match the Bandung refinement.

**Stack (required by the brief):** **Playwright** and **[playwright-bdd](https://vitalets.github.io/playwright-bdd/)**.

---

## Deliverables in this repository

| Area | What to include |
|------|------------------|
| **QA Basic** | Gherkin-style edge scenarios (e.g. `QA_BASIC.feature` at repo root). |
| **API automation** | Automated GET + assertions for the Reqres endpoint (under `test-automation/`). |
| **Web automation** | Playwright BDD flow for jobs site + Bandung filter (under `test-automation/`). |

See **`test-automation/readme.md`** for install, run, and project-specific commands.

---

## Tech stack (automation)

- **Playwright** — browser and API automation.  
- **playwright-bdd** — Gherkin/BDD-style features and steps.  
- Details: `test-automation/package.json`, `playwright.config.ts`, and CI under `test-automation/.github/workflows/`.

---

## Evaluation criteria (from the brief)

1. Efficient, effective solutions; behaviour matches expectations.  
2. Strong focus on **critical** areas under test.  
3. Clear, logical project layout.  
4. Documentation explaining **decisions and reasoning**.  
5. Readable, well-commented code.  
6. Sensible **style** (industry-standard).  
7. **Git history** with clear commit messages.

---

## Learning focus

- Edge-case thinking and Gherkin expression.  
- API contract checks (status + payload).  
- End-to-end web checks with Playwright + BDD.  
