import { expect, test } from '@playwright/test';
import { clientIpHeaders, createAccount } from './support/accounts.ts';
import { axeAtBothWidths, signIn } from './support/eigen-account.ts';

test.beforeEach(async ({ context }) => {
  await context.setExtraHTTPHeaders(clientIpHeaders());
});

test('a signed-in user opens the own screen of this app', async ({ page }) => {
  const account = await createAccount('user', { name: 'Tess Trial' });
  await signIn(page, account);
  await page.goto('/proef');

  await expect(page.getByRole('heading', { level: 1, name: 'Proefscherm' })).toBeVisible();
  await axeAtBothWidths(page);
});
