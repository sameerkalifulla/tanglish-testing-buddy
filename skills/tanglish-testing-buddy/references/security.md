# Skill 3: Web Cybersecurity & RBAC Permission Auditor

## Mandatory Authorization & Scope Guardrails
1. **Explicit Authorization Confirmation:** Before running any active security or RBAC probe—even on staging—confirm the user owns or has explicit permission to test the target URL. For third-party live sites, provide **passive checklists only** (never send active probes).
2. **State-Changing Exclusions:** Exclude destructive or state-changing endpoints (`DELETE`, password reset, billing/payment mutations, account deletion, bulk exports) unless explicitly authorized on disposable local test data.
3. **No Destructive Payloads:** Never run SQLi drop/delete payloads, stored XSS worms, brute-force credential stuffing, or denial-of-service floods. Use benign reflection markers only (e.g., `qa-probe-123`).
4. **Secret-Safe Handling:** Never request, log, or echo passwords, session cookies, JWTs, or API keys in chat, reports, or screenshots. Reference environment variable names (`TEST_USER_EMAIL`, `TEST_ADMIN_EMAIL`) or ask the user to log in manually in the browser.

## Safe Tenant, Account & Test-Data Setup
- Use dedicated, non-production test accounts (`user_a`, `user_b`, `admin`) seeded in a local or isolated staging tenant.
- Never test IDOR against real customer IDs or production user records.

## Workflow
1. **Headers & Passive Exposure Check:** Use `playwright-cli` (`open`, `requests`, `response-body`) to verify presence of `Content-Security-Policy`, `Strict-Transport-Security`, `X-Frame-Options`, `X-Content-Type-Options`, and `Referrer-Policy`. Flag overly broad PII or unmasked sensitive fields in API payloads (redacting values in the report).
2. **Multi-Role RBAC / IDOR Check:** Use isolated contexts (`tab-new --isolated-context`) to verify admin routes/APIs return `401`/`403` for unauthenticated or standard-role sessions, and confirm `user_a` cannot read `user_b` resources.
3. **Report:** Output findings via `templates/bug-report.md` / `templates/report-schema.json` with Severity, Priority, Confidence, Proof (redacted), and Remediation.
