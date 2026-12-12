# Skill 2: Autonomous Playwright Automation Playbook

## 1. Playwright Setup (Never Assume Pre-Installed)
Before writing `.spec.ts` files, check if `@playwright/test` and `playwright.config.ts` exist in the chosen test workspace:
- **File Ownership Decision:** Explicitly confirm whether generated tests belong in the target app's `tests/` directory or in a separate `./qa-workspace/` folder. Never modify application source code (`src/`, `app/`, `components/`).
- If Playwright is not set up, scaffold from `templates/`:
  - `templates/package.json` (`@playwright/test`, `dotenv`)
  - `templates/playwright.config.ts` (`baseURL` via `process.env.BASE_URL`, desktop + mobile projects, HTML + JSON + list reporters, `trace: 'retain-on-failure'`, `screenshot: 'only-on-failure'`)
  - `templates/.env.example` (environment variable names for test credentials—never hardcode secrets in `.spec.ts` or chat)
  - `templates/fixtures.ts` (shared console/pageerror capture fixture)

## 2. Live DOM Inspection & Locator Priority
1. Inspect the running app via `playwright-cli` (`open`, `snapshot`, `click`, `fill`) to capture real accessibility roles, labels, and test IDs.
2. Prefer `getByRole`, `getByLabel`, `getByPlaceholder`, and `getByTestId`. Avoid brittle XPath selectors and `waitForTimeout()`.

## 3. Anti-Masking Guardrails & Self-Healing Stop Conditions
When `npx playwright test` fails, **classify the root cause before touching any test code**:
1. **`locator_change` (Safe to self-heal):** The feature still works visually in the live DOM, but an element's label, role, or test ID changed.
2. **`application_bug` (STOP self-healing immediately):** The UI failed to load, returned an unexpected 4xx/5xx error, threw a console/pageerror, or failed a business assertion.
3. **`environment_issue` (STOP self-healing immediately):** The dev server is down, `BASE_URL` is unreachable, auth env vars are missing/expired, or a network timeout occurred.

### Mandatory Safety Rules
- **Never Weaken Assertions:** Never delete an assertion, broaden a regex, or add `|| true` / `.catch(() => {})` just to turn a red test green.
- **Preserve Evidence:** Before any self-heal edit, preserve the original failing test output, trace (`test-results/.../trace.zip`), and failure screenshot.
- **Retry Cap:** Maximum `3` self-heal attempts (or user-configured limit) for `locator_change` only. If still failing, stop and file a formal report using `templates/bug-report.md`.
- **Clean Diff Rule:** Only add/update files inside the designated test directory (`tests/` or `qa-workspace/`).
