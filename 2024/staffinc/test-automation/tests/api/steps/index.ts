import { expect } from '@playwright/test';
import { createBdd } from 'playwright-bdd';
import { test } from './fixtures';

const { When, Then } = createBdd(test);

When('I send a GET request to {string}', async ({ request, lastResponse }, route: string) => {
  lastResponse.data = await request.get(route);
});

Then('I see in response field {string} containing {int}', async ({ lastResponse }, field: string, value: number) => {
    const body = await lastResponse.data?.json();
    expect(await body).toMatchObject({
        data: expect.objectContaining({
          [field]: value
        })
    });
});