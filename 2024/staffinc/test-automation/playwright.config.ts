import { defineConfig, devices } from "@playwright/test";
import { defineBddConfig, cucumberReporter } from "playwright-bdd";

const createBddConfig = (testPath: string) => defineBddConfig({
  features: `tests/${testPath}/features/*.feature`,
  steps: `tests/${testPath}/steps/*.ts`,
  outputDir: `tests/${testPath}/.feature-gen/`
});

const testDirWeb = createBddConfig('web');
const testDirAPI = createBddConfig('api');

export default defineConfig({
  testDir: './',
  reporter: [
    cucumberReporter("html", {
      outputFile: "cucumber-report/index.html",
      externalAttachments: true,
      attachmentsBaseURL: "http://127.0.0.1:8080/data",
    }),
    ["html", { open: "never" }],
  ],
  use: {
    screenshot: "on",
    trace: "on",
  },
  projects: [
    {
      name: 'API',
      testDir: testDirAPI,
      use: {
        baseURL: 'https://reqres.in',
        headless: true,
      },
    },
    {
      name: "chromium",
      testDir: testDirWeb,
      use: { ...devices["Desktop Chrome"] },
    },
  ],
});
