import { expect } from "@playwright/test";
import { Given, When, Then } from "./fixtures";

Given("I am on the jobs.staffinc.co home page", async ({ page }) => {
  await page.goto("https://jobs.staffinc.co/");
});

When("I select {string} as Preferensi Kerja", async ({ page }, name: string) => {
  await page.getByText('Mau kerja dimana?').click();
  await page.getByText('Lokasi Pekerjaan').click();
  await page.locator('css=.ant-select-disabled.ant-select-show-search').click();
  await page.locator('css=.ant-input.css-acm2ia').first().fill('Jawa Barat');
  await page.getByText('Jawa Barat').click();
  await page.locator('css=.ant-select-single.ant-select-show-arrow').click();
  await page.locator('css=.ant-input.css-acm2ia').last().fill('Kota Bandung');
  await page.getByLabel('Kota Bandung').check();
  await page.getByRole('button', { name: 'Simpan' }).click();
});

Then("I should see all job listings located in {string}", async ({ page }, text: string) => {
  await page.getByText('Lihat Semua').nth(1).click();
});
