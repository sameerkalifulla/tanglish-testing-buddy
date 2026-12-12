import { test as base, expect } from '@playwright/test';

type QaFixtures = {
  consoleErrors: string[];
};

export const test = base.extend<QaFixtures>({
  consoleErrors: async ({ page }, use) => {
    const errors: string[] = [];
    page.on('console', (msg) => {
      if (msg.type() === 'error') {
        errors.push(msg.text());
      }
    });
    page.on('pageerror', (err) => {
      errors.push(err.message);
    });
    await use(errors);
  },
});

export { expect };
