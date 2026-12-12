# Skill 1: Manual Testing Playbook (Beginner Tanglish + Formal STLC)

## Mode Selection
- **Beginner Mode (Default):** Explain test scenarios, inputs to try, expected behavior, and bugs in simple everyday Tanglish without heavy QA acronyms.
- **Formal Mode (When requested for Jira/Excel/CI/English):** Use the standardized templates in `templates/`:
  - `templates/test-summary.md` (or JSON matching `templates/report-schema.json`)
  - `templates/bug-report.md`
  - `templates/rtm-template.md`

## Formal Report Standards
1. **Separate Confirmed Bugs from Hypotheses:**
   - `confirmed_bug`: Directly observed in the live browser/DOM/network with attached screenshot, trace, or console log evidence.
   - `hypothesis`: Suspected risk or edge case inferred from code/UI that has not been reproduced live yet.
2. **Required Bug Report Fields:**
   - ID, Title, Classification (`confirmed_bug` | `hypothesis`), Failure Category (`application_bug` | `locator_change` | `environment_issue` | `accessibility_violation` | `security_risk`)
   - Severity (`Critical` | `High` | `Medium` | `Low`) and Priority (`P0` | `P1` | `P2` | `P3`)
   - Confidence Level (`high` | `medium` | `low`)
   - Environment (OS, browser, viewport, base URL, `playwright-cli` version)
   - Reproduction Steps, Expected vs. Actual Behavior, and Evidence paths
3. **Test Design Techniques:**
   - Boundary Value Analysis (`min-1`, `min`, `min+1`, `max-1`, `max`, `max+1`), Equivalence Partitioning, Decision Tables, State Transition flows, and Error Guessing.
4. **API & Database Verification:**
   - Document Postman/HTTP assertions (status codes, schema fields) and read-only SQL `SELECT` queries for persistence verification.
