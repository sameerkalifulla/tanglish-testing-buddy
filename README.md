# Tanglish Testing Buddy

An installable QA skill that helps testers work in **Tanglish** (Tamil written in English letters) across **Google Antigravity, Claude Code, and Cowork-compatible agents**. It combines live browser testing, test design, security and RBAC checks, network chaos testing, accessibility audits, and PR demo recording in one five-in-one workflow powered by `playwright-cli`.

## Version & Compatibility
| Component | Supported Versions |
| --- | --- |
| Skill Version | `1.1.0` (see [CHANGELOG.md](CHANGELOG.md)) |
| Google Antigravity | Antigravity IDE / CLI (`.agent/skills` & `~/.gemini/antigravity/skills`) |
| Claude Code | Any version supporting `~/.claude/skills/<name>/SKILL.md` |
| Cowork / Shared Agents | `~/.agents/skills/<name>/SKILL.md` |
| Node.js | `>= 18.0.0` (tested on Node `v22` and `v24`) |
| `@playwright/cli` | `>= 0.1.19` |

## Prerequisites & Supported Platforms
- **Platforms:** macOS, Linux, Windows (PowerShell via `setup.ps1` or Git Bash via `setup.sh`)
- **Tools:** `node`, `npx`, and `@playwright/cli` (`npm install -g @playwright/cli`)

## Installation & Upgrade

### macOS / Linux / Git Bash
```bash
git clone https://github.com/sameerkalifulla/tanglish-testing-buddy.git
cd tanglish-testing-buddy
chmod +x setup.sh
./setup.sh --dry-run   # preview target paths and prerequisite checks
./setup.sh             # install to workspace + Antigravity + Claude + Cowork
```

### Windows PowerShell
```powershell
git clone https://github.com/sameerkalifulla/tanglish-testing-buddy.git
cd tanglish-testing-buddy
.\setup.ps1 -DryRun
.\setup.ps1
```

### Installer Flags
| Bash (`setup.sh`) | PowerShell (`setup.ps1`) | Behavior |
| --- | --- | --- |
| `--dry-run` | `-DryRun` | Preview changes without writing or deleting files |
| `--workspace-only` | `-WorkspaceOnly` | Target only `./.agent/skills/tanglish-testing-buddy` |
| `--user-only` | `-UserOnly` | Target only global user skill directories |
| `--force` | `-Force` | Overwrite customized existing installations & clean stale files |
| `--uninstall` | `-Uninstall` | Remove installed skill directories |

## 5 Built-In Testing Capabilities
1. **Manual QA & Formal Reporting:** Beginner Tanglish guides or formal English/JSON reports ([report-schema.json](skills/tanglish-testing-buddy/templates/report-schema.json), [bug-report.md](skills/tanglish-testing-buddy/templates/bug-report.md), [rtm-template.md](skills/tanglish-testing-buddy/templates/rtm-template.md)).
2. **Autonomous Playwright Automation:** Scaffolds Playwright from [templates/](skills/tanglish-testing-buddy/templates/playwright.config.ts) when missing, inspects live DOM, and enforces strict anti-masking self-healing stop conditions.
3. **Cybersecurity & RBAC Auditor:** Requires explicit authorization before active probes, excludes destructive/state-changing endpoints, uses `.env` (never chat secrets), and runs isolated multi-role IDOR checks.
4. **Chaos & Network Failure Tester:** Simulates `401/403`, `408`, `429`, `500–504`, malformed JSON, empty payloads, partial outages, offline mode, and double-clicks—then cleans up intercepted routes.
5. **UI/Mobile, WCAG Accessibility & PR Demo Recorder:** Audits Desktop (`1280x720`) vs Mobile (`390x844`), keyboard/focus/contrast/reflow/reduced-motion with WCAG references, and records chaptered PR demo videos.

## File Ownership & Secret Safety
- **Generated Tests:** The skill asks whether generated `.spec.ts` files belong in the target app's `tests/` folder or an isolated `./qa-workspace/` folder, and never edits application source code.
- **Credentials:** Copy [`.env.example`](skills/tanglish-testing-buddy/templates/.env.example) to `.env` for test accounts. Never paste passwords, cookies, or API tokens into chat.

## Example Prompts & Real Outputs

### 1. Passing Smoke Test (Tanglish Mode)
**Prompt:**
> `Use tanglish-testing-buddy: http://localhost:3000 login flow smoke test pannu`

**Expected Output:**
```text
Login flow live-aa check pannitten machi!
- Desktop (1280x720) & Mobile (390x844): PASS (no horizontal overflow)
- Valid login via TEST_USER_EMAIL (.env): PASS (redirected to /dashboard)
- Console / Network errors: 0
- Saved spec: tests/login.spec.ts (3/3 passed)
```

### 2. Discovered Bug (Formal Mode)
**Prompt:**
> `Use tanglish-testing-buddy: mode=chaos, report=formal http://localhost:3000 checkout-la 500 error test pannu`

**Expected Output (using `templates/bug-report.md`):**
```markdown
## Bug Report: BUG-001 — Checkout crashes to blank screen on HTTP 500
- **Classification:** confirmed_bug
- **Failure Category:** application_bug
- **Severity:** High | **Priority:** P1 | **Confidence Level:** High
- **Environment:** Windows 11 / Chromium / 1280x720 / http://localhost:3000
- **Steps to Reproduce:**
  1. Open `/checkout` and intercept `POST /api/orders` to return `500`.
  2. Click "Place Order".
- **Expected Behavior:** Show a friendly retry banner and preserve form data.
- **Actual Behavior:** Unhandled `TypeError` crashes React tree to a white screen.
- **Evidence:** `test-results/checkout-500/error.png`, `trace.zip`
```

## Troubleshooting
- **`@playwright/cli not detected`:** Run `npm install -g @playwright/cli` and verify with `npx @playwright/cli --version`.
- **`Customized files detected` during upgrade:** You edited an installed skill file. Pass `--force` (or `-Force` in PowerShell) to replace it with the latest version.
- **Skill not showing in Antigravity/Claude:** Start a new conversation after running `setup.sh` / `setup.ps1` so global skills reload.

## Validation & CI
Run the built-in validation suite (frontmatter, JSON schemas, markdown links, and installer smoke tests):
```bash
node scripts/validate.mjs
```

## License
[MIT](LICENSE)
