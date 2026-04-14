# Kitabisa — Technical Test (Test Engineer)

This repository contains **code** and automation for the **Kitabisa** technical test (**questions 3–5** in the brief: SQL, API automation, web automation). **Non-code** answers (questions **1–2**) are typically delivered via **Google Docs/Sheets** per the instructions.

**Official brief:** [`docs/Tech Test - Test Engineer (3 & 4).pdf`](./docs/Tech%20Test%20-%20Test%20Engineer%20(3%20%26%204).pdf)

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/Tech Test - Test Engineer (3 & 4).pdf`](./docs/Tech%20Test%20-%20Test%20Engineer%20(3%20%26%204).pdf) | Full instructions: timeline, submission, **all 5 questions** |

---

## Table of contents

- [Instructions (from the PDF)](#instructions-from-the-pdf)
- [Questions overview](#questions-overview)
- [Repository layout (this repo)](#repository-layout-this-repo)
- [How to run](#how-to-run)

---

## Instructions (from the PDF)

- **Deadline:** **3 days** to send answers.  
- **Non-code** (questions 1–2): may use **Google Docs** or **Google Sheets** and share the **link**.  
- **Code** (questions 3–5): use a **private GitHub** repository and invite **`test.engineer@kitabisa.com`** as a **collaborator**.

---

## Questions overview

### 1. Bug hunt & bug report (non-code)

- Explore **https://kitabisa.com/**, **https://salingjaga.com/**, and Kitabisa **mobile** apps (**iOS** and **Android**).  
- Find **at least 4 bugs** (more is better).  
- Produce a **clear bug report** (title, steps, expected vs actual, environment, etc.).

### 2. Test cases — Salingjaga (non-code)

- Target: **https://salingjaga.com/**  
- Write **positive** and **negative** test cases.  
- At least **3 scenarios** (the brief stresses **scenarios**, not merely “3 test cases”).

### 3. SQL (non-code / document)

- Write **database queries** using the **tables shown** in the assessment PDF (see the diagram on the PDF — **Order**, **Product**, **Customer**, etc.).  
- **a.** `product_id` and `amount` from **order**, ordered from **low price to high price**.  
- **b.** `customer_name` who bought **product_id** `P1001` **and** `P1003`.  
- **c.** All **Product** details for products bought by customers **Rudi** and **Nabila**.  
- **d.** `product_name` **most frequently ordered** by customers.

### 4. API automation — Reqres (code)

- Base URL: **https://reqres.in/**  
- **Preferred stack:** **Mocha + Chai + TypeScript** (per PDF).  
- Automate:  
  - **a.** GET single user  
  - **b.** POST register — **success** and **failure**  
  - **c.** POST login — **success** and **failure**  
  - **d.** PATCH update user  

**Implementation:** [`api-test-automation/`](./api-test-automation/) — see [`api-test-automation/README.md`](./api-test-automation/README.md).

### 5. Web automation — Salingjaga (code)

- Automate the **test cases** you created for **question 2** against **https://salingjaga.com/**.  
- **Preferred stack:** **WebdriverIO + TypeScript** (per PDF).  

**Implementation:** [`web-test-automation/`](./web-test-automation/) — see [`web-test-automation/README.md`](./web-test-automation/README.md).

---

## Repository layout (this repo)

| Path | Role |
|------|------|
| [`docs/`](./docs/) | Official **Tech Test - Test Engineer (3 & 4).pdf** |
| [`api-test-automation/`](./api-test-automation/) | Reqres API tests (**Mocha + Chai + TypeScript**) |
| [`web-test-automation/`](./web-test-automation/) | Salingjaga UI tests (**WebdriverIO + TypeScript**) |

---

## How to run

**API tests**

```bash
cd api-test-automation
npm install
```

**Web tests**

```bash
cd web-test-automation
npm install
```

---

## Notes

- Questions **1–2** and **SQL (3)** are usually submitted as **links** to Docs/Sheets; keep them consistent with what you describe here.  
- Ensure **`test.engineer@kitabisa.com`** has access to the **private** GitHub repo used for this submission.
