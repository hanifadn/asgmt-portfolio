# Lion Parcel — Pre-test Recruitment (Quality Assurance Engineer)

This repository contains solutions for the **Lion Parcel** QA pre-test. The official wording is in [`docs/Pre test Recruitment Quality Assurance Engineer LionParcel (3).pdf`](./docs/Pre%20test%20Recruitment%20Quality%20Assurance%20Engineer%20LionParcel%20(3).pdf).

---

## Documentation

| File | Description |
|------|-------------|
| [`docs/Pre test Recruitment Quality Assurance Engineer LionParcel (3).pdf`](./docs/Pre%20test%20Recruitment%20Quality%20Assurance%20Engineer%20LionParcel%20(3).pdf) | All three assignments, I/O examples, and submission notes |

---

## Table of contents

- [Assignments (from the official PDF)](#assignments-from-the-official-pdf)
- [Repository layout](#repository-layout)
- [How to run / verify](#how-to-run--verify)
- [Submission (from PDF)](#submission-from-pdf)

---

## Assignments (from the official PDF)

### Assignment 1 — API automation (Robot Framework)

- Use **[Reqres](https://reqres.in/)** API documentation.  
- Automate:  
  - **GET — single user**  
  - **POST — create user**  
- **Stack:** **Robot Framework** + **Python**, written in **Gherkin style**.  
- **Code:** [`assignment-1/`](./assignment-1/) (see `assignment-1/readme.md`).

### Assignment 2 — Web automation (Sauce Demo)

- Target: **[https://www.saucedemo.com](https://www.saucedemo.com)**  
- Automate the **shopping cart checkout** user journey.  
- **Stack:** **Robot Framework** + **Python**, **Gherkin style**.  
- **Code:** [`assignment-2/`](./assignment-2/) (see `assignment-2/readme.md`).

### Assignment 3 — Coding exercise (sorting)

- Implement a **reusable function** that returns integers sorted **descending**, with **even numbers first**, then **odd** numbers.  
- **Example:**  
  - **Input:** `[3,2,5,1,8,9,6]`  
  - **Output:** `[8,6,2,9,5,3,1]`  
- Attach **source code** and a **screenshot** of the output in the deliverable (per PDF).  
- **Code:** [`assignment-3/`](./assignment-3/) (e.g. `sort_even_odd_desc.py`, see `assignment-3/readme.md`).

---

## Repository layout

```text
lion-parcel/
├── docs/                    # Official pre-test PDF
├── assignment-1/            # Reqres GET/POST — Robot Framework
├── assignment-2/            # Sauce Demo checkout — Robot Framework
├── assignment-3/            # Sorting function + screenshot
└── readme.md                # This file
```

---

## How to run / verify

| Assignment | Where to look |
|------------|----------------|
| **1** | `assignment-1/readme.md`, `requirements.txt`, tests under `assignment-1/tests/` |
| **2** | `assignment-2/readme.md`, `requirements.txt`, tests under `assignment-2/tests/` |
| **3** | Run your language entry point from `assignment-3/` and compare output to the expected array above |

Use Python 3 + Robot Framework as described in each assignment’s `requirements.txt` / readme.

---

## Submission (from PDF)

- **GitHub:** “Upload all Assignment in github, **except Assignment 2.b**” (verbatim from the brief—confirm with HR if “2.b” refers to a specific file or sub-task).  
- Assignment 3: attach **code** and **screenshot** of the output in the document/deliverable as required.
