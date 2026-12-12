# Skill 1: Manual Testing Playbook (Beginner Tanglish + Corporate STLC)

## Mode Selection
- **Beginner / Normal User Mode (Default):** Explain test scenarios, inputs to try, expected behavior, and bugs in simple everyday Tanglish without heavy QA acronyms.
- **Corporate Office Mode (When asked for Jira/Excel/English format):** Generate copy-paste-ready English artifacts below.

## Corporate Deliverables
1. **Test Design Techniques:** Apply Boundary Value Analysis (min-1, min, min+1, max-1, max, max+1), Equivalence Partitioning, Decision Tables (truth table for multi-rule logic), State Transition flows, and Error Guessing (double-click, back button, session timeout).
2. **Test Case Table:**
   `| TC_ID | Suite | Technique | Scenario Type | Title | Preconditions | Test Steps | Test Data | Expected Result |`
3. **Requirement Traceability Matrix (RTM):**
   `| Req_ID | Requirement Summary | Mapped TC_IDs | Coverage Status |`
4. **API & Database Checks:** Postman/Swagger request + expected status/payload assertions, plus exact SQL `SELECT` queries to verify backend persistence.
5. **Jira Bug Report:** Summary, Environment, Severity & Priority, Preconditions, Steps to Reproduce, Actual vs. Expected Result, and Defect Lifecycle status.
