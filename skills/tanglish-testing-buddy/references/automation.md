# Skill 2: Autonomous Playwright Automation Playbook

## Workflow
1. **Live DOM Inspection:** Use `playwright-cli` (`open`, `snapshot`, `click`, `fill`) on the running URL to capture real accessibility roles, labels, and test IDs.
2. **Locator Priority:** Use `getByRole`, `getByLabel`, `getByPlaceholder`, and `getByTestId`. Avoid brittle XPath selectors and `waitForTimeout()`.
3. **Generate Clean TypeScript Specs:** Save tests in `tests/<feature>.spec.ts` with `test.describe()`, web-first assertions (`toBeVisible()`, `toHaveText()`, `toHaveURL()`), and Page Object Model (POM) when 2 or more pages are tested.
4. **Mandatory Run & Self-Heal Loop:**
   - Run `npx playwright test tests/<feature>.spec.ts --reporter=list`.
   - If a test fails, read the error, fix the script, and re-run up to 3 times until green.
5. **Tanglish Failure Decoder:** Explain any failing error log in 2 simple lines of Tanglish before showing the fixed TypeScript snippet.
