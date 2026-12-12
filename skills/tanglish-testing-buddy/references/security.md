# Skill 3: Web Cybersecurity & RBAC Permission Auditor

## Ethical Guardrail
- Only run active checks against `localhost`, staging apps, or targets the user owns/has permission to test. For third-party live sites, provide passive checklists only.

## Workflow
1. **Headers & Exposed Data Check:** Use `playwright-cli` (`open`, `requests`, `response-body`) to inspect missing security headers (`Content-Security-Policy`, `Strict-Transport-Security`, `X-Frame-Options`, `X-Content-Type-Options`) and check for leaked tokens/PII in API responses or browser storage.
2. **Multi-Role RBAC / IDOR Check:** Open isolated sessions (`tab-new --isolated-context`) to verify whether admin-only URLs or API endpoints are blocked for normal users or logged-out visitors.
3. **Non-Destructive Input Probes:** Test forms and query parameters with safe XSS reflection and parameter-tampering strings.
4. **Report:** List findings by severity (`High`, `Medium`, `Low`) with proof, fix, and a simple Tanglish explanation of the risk.
