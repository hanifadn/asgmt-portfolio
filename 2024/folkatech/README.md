# Folkatech — Quality Assurance Automation Assessment

This repository contains work for **Folkatech**’s QA automation assessment. The official instructions are in [`docs/Technical Test - QA Automation.pdf`](./docs/Technical%20Test%20-%20QA%20Automation.pdf).

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/Technical Test - QA Automation.pdf`](./docs/Technical%20Test%20-%20QA%20Automation.pdf) | Tasks (login, API, performance), URLs, credentials, deadlines, grading criteria |

---

## Table of contents

- [Official brief (summary)](#official-brief-summary)
- [Repository layout](#repository-layout)
- [How to run](#how-to-run)
- [Submission notes (from PDF)](#submission-notes-from-pdf)

---

## Official brief (summary)

### 1. Automated test — Login (**Lapor!** web app)

- **Positive:** User logs in with **valid** credentials.  
- **Negative:** Login **fails** with invalid credentials and an **appropriate error message** is shown.  
- **Original requirement:** **Selenium WebDriver + Java** (or another language you are comfortable with); **screenshot on failure**.  
- **App URL:** [https://lapor.folkatech.com](https://lapor.folkatech.com)  
- **Demo credentials (from brief):** `admin@example.com` / `password`

### 2. API testing automation — submit report (“Laporkan”)

- **Positive:** Submit a **new report** with **valid** data → **success** response.  
- **Negative:** Submit with **incomplete** data → **correct error** response.  
- **Original requirement:** Automate with **Postman**; assert **JSON structure** and **content**.  
- **Collection:** [bit.ly/3Z4RMvI](https://bit.ly/3Z4RMvI)

### 3. Performance testing — “Laporkan” API (**JMeter**)

- **100 users** submitting reports **concurrently**.  
- Measure **response time** and **throughput**.  
- Analyse **bottlenecks** under load.  
- **Deliverable:** **Report** with **charts** and analysis.

### Grading themes (from PDF)

- Clean, modular automation; solid **assertions** and **waits**.  
- API: status codes, payloads, **error handling**, **JSON structure**.  
- JMeter: realistic **test plan**, **threads / ramp-up**, result **analysis**, clear **reporting**.

### Mobile app (reference only)

- Link in PDF: [bit.ly/4dEG0Na](https://bit.ly/4dEG0Na)

---

## Repository layout

| Path | Contents |
|------|----------|
| [`automated-test/`](./automated-test/) | Playwright-based **login** and **API report** automation (see `automated-test/README.md`). |
| [`performance-test/`](./performance-test/) | JMeter test plan (e.g. `performance-test-api-laporkan.jmx`) and related performance assets. |
| [`docs/`](./docs/) | Official **Technical Test - QA Automation.pdf** |

> The PDF specifies **Selenium** for UI and **Postman** for API; this repo may implement equivalent coverage with **Playwright** and scripted API checks—see `automated-test/` for what is actually implemented.

---

## How to run

1. **Automated tests (login + API):**  
   ```bash
   cd automated-test
   ```  
   Follow **`automated-test/README.md`** for `npm install`, env, and `npx playwright test`.

2. **Performance (JMeter):**  
   Open **`performance-test/performance-test-api-laporkan.jmx`** in Apache JMeter and run per your environment, or use CLI as documented locally.

---

## Submission notes (from PDF)

- Invite **`technical.folkatech@gmail.com`** to the GitHub repository.  
- **Deadline:** **2 × 24 hours** from receiving the test.  
- You may also send results as a **zip** to **`hrd@folkatech.com`** (cc: **`rhmtsaepuloh@folkatech.com`**).
