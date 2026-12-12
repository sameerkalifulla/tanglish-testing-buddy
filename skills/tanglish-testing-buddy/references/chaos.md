# Skill 4: Zero-Backend Chaos & Network Resilience Tester

## Scope & Safety
- Run chaos route interception only on `localhost`, staging, or authorized test targets.
- Never intercept real payment gateways or third-party production APIs with live credentials.

## Chaos Test Matrix
1. **HTTP Error Simulation (`playwright-cli` `route`):**
   - **Auth/Permission Failures:** `401 Unauthorized`, `403 Forbidden` (verify clean redirect to login or permission banner without infinite redirect loops).
   - **Timeouts & Rate Limits:** `408 Request Timeout`, `429 Too Many Requests` (verify backoff/retry message and no UI freeze).
   - **Server & Gateway Outages:** `500 Internal Server Error`, `502 Bad Gateway`, `503 Service Unavailable`, `504 Gateway Timeout`.
2. **Payload Corruption & Partial Outages:**
   - **Malformed JSON:** Return invalid JSON (`{broken`) with `200 OK` to verify defensive parsing and error boundaries.
   - **Empty / Null Responses:** Return `[]`, `{}`, or `null` for required lists/objects to catch `Cannot read properties of undefined` crashes.
   - **Partial Outage:** Fail only one secondary widget API (e.g., `/api/recommendations` -> `500`) while primary page APIs succeed; verify the rest of the page remains usable.
3. **Network State, Retry Limits & Duplicate Submission:**
   - Toggle `offline` and slow 3G (`network-state-set`) mid-submit; verify loading spinners clear, form inputs are preserved, and retry limits are bounded.
   - Rapidly double-click submit/checkout buttons and trigger Back/Refresh during pending requests to verify idempotency and prevent duplicate records.

## Mandatory Cleanup
- After chaos checks finish, **unroute all intercepted endpoints** and reset `network-state-set` back to online/default so subsequent tests or user sessions are not left in a broken browser state.
- Report resilience gaps using `templates/bug-report.md` with screenshots and console logs.
