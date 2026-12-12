# Tanglish Testing Buddy (5-in-1 Autonomous QA Skill)

A friendly, all-in-one AI QA partner for **Google Antigravity** and **Claude Code**. It chats with testers like a helpful teammate in **Tanglish** (Tamil written in English letters), asks clarifying questions when needed, and runs live browser testing using `playwright-cli` across 5 core QA disciplines.

## 5 Built-In Testing Skills
1. **Manual QA Buddy:** Plain Tanglish step-by-step testing guides for beginners, plus corporate English test case tables (BVA, EP, Decision Tables, State Transition), RTM, API/SQL checks, and Jira bug reports.
2. **Autonomous Playwright Tester:** Explores live web apps via `playwright-cli`, runs functional and negative checks, writes clean English `.spec.ts` tests, and self-heals until tests pass.
3. **Cybersecurity & RBAC Auditor:** Checks security headers, exposed tokens/PII, and isolated multi-role IDOR/permission leaks.
4. **Chaos & Network Failure Tester:** Simulates API 500/429 errors, offline mode, and double-click stress to catch UI crashes before production.
5. **UI/Mobile Polish & PR Demo Video Recorder:** Audits desktop vs. mobile layouts and dark mode, and records chaptered walkthrough videos with ready-to-paste PR descriptions.

## Quick Install
```bash
git clone https://github.com/sameerkalifulla/tanglish-testing-buddy.git
cd tanglish-testing-buddy
chmod +x setup.sh && ./setup.sh
```

## Example Prompts
- **Friend-First Interactive Start:** `Use tanglish-testing-buddy: Machi enoda pudhu web app test pannanum, help pannu`
- **Autonomous Live Test:** `Use tanglish-testing-buddy: https://the-internet.herokuapp.com/login test pannu`
- **Chaos + Security Check:** `Use tanglish-testing-buddy: http://localhost:3000-la API fail aana app crash aaguthaa nu chaos test pannu, koodave security headers check pannu`
- **PR Demo Video:** `Use tanglish-testing-buddy: http://localhost:3000 flow-a record panni PR demo video and markdown kudu`

## Repository Structure
```text
tanglish-testing-buddy/
├── README.md
├── LICENSE
├── setup.sh
└── skills/
    └── tanglish-testing-buddy/
        ├── SKILL.md
        └── references/
            ├── manual.md
            ├── automation.md
            ├── security.md
            ├── chaos.md
            └── ui-demo.md
```

## License
MIT
