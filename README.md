# Assignment portfolio

Personal archive of **technical assessments** and **take-home tests** (QA, test automation, SDET), grouped by **calendar year** and **company / context**.

This folder is a **single workspace**: assessment PDFs, spreadsheets, and code live under `YYYY/<project>/`. Open each project’s own `README.md` for stack, how to run, and links to the original brief in `docs/`.

**Nested Git metadata** under each subproject has been removed so you can treat this directory as **one** tree (or initialize a **single** Git repository at the root if you want version control for the whole portfolio).

---

## Layout

```text
asgmt-portfolio/
├── README.md                 # This file
├── 2024/                     # Submissions from 2024
│   ├── esb/
│   ├── folkatech/
│   ├── ideku/
│   ├── lion-parcel/
│   ├── parkee/
│   └── staffinc/
└── 2025/                     # Submissions from 2025
    ├── infokes/
    ├── kitabisa/
    └── lionparcel/
```

---

## Projects (index)

| Year | Folder | Focus (short) |
|------|--------|----------------|
| 2024 | [`esb/`](./2024/esb/) | QA Engineer L2 — practical + Reqres API + Robot Framework (OrangeHRM) |
| 2024 | [`folkatech/`](./2024/folkatech/) | QA automation — Lapor! login/API, JMeter |
| 2024 | [`ideku/`](./2024/ideku/) | Ideku QA — Playwright OrangeHRM, Python utils |
| 2024 | [`lion-parcel/`](./2024/lion-parcel/) | Lion Parcel pre-test — Robot Framework, Sauce Demo, coding task |
| 2024 | [`parkee/`](./2024/parkee/) | PARKEE — Robot Framework OrangeHRM |
| 2024 | [`staffinc/`](./2024/staffinc/) | Staffinc SDET — Gherkin, Reqres API, jobs site (Playwright BDD) |
| 2025 | [`infokes/`](./2025/infokes/) | Infokes QA — theory + Postman cases; Playwright OpenMRS automation |
| 2025 | [`kitabisa/`](./2025/kitabisa/) | Kitabisa test engineer — Reqres (Mocha/Chai), Salingjaga (WebdriverIO) |
| 2025 | [`lionparcel/`](./2025/lionparcel/) | Lion Parcel assignments (see project README) |

---

## Documentation habit

Most projects keep the **official brief** under **`docs/`** (PDF, XLSX). Paths and encoding vary; start from each project’s README.

---

## Tooling (typical)

- **Robot Framework**, **Playwright**, **WebdriverIO**, **Mocha/Chai**, **JMeter**, **Postman** (depending on folder).
- **Node.js** and/or **Python** for installs — see per-project README.

---

## License & use

Contents are for **personal portfolio and recruiter review**. Respect **confidentiality** stated in any employer PDF (private repos, no public redistribution of unreleased questions).
