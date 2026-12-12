# Changelog

All notable changes to `tanglish-testing-buddy` are documented in this file.

## [Unreleased]
### Changed
- Reworked the repository and skill descriptions to emphasize all five built-in testing capabilities and supported Agent environments.
- Updated repository discovery metadata for Tanglish QA, Playwright automation, security, accessibility, and chaos testing.

## [1.1.0] - 2026-12-12
### Added
- Hardened `setup.sh` (macOS/Linux/Git Bash) and `setup.ps1` (Windows PowerShell) with `--dry-run`, `--uninstall`, `--force`, `--workspace-only`, `--user-only`, prerequisite checks, custom-edit protection, and stale-file cleanup.
- Cowork-style global skill path (`~/.agents/skills/tanglish-testing-buddy`) alongside Antigravity and Claude Code paths.
- Playwright starter templates (`package.json`, `playwright.config.ts`, `.env.example`, `fixtures.ts`).
- Formal report schemas and templates (`report-schema.json`, `bug-report.md`, `test-summary.md`, `rtm-template.md`).
- Expanded Chaos matrix (`401/403`, `408`, `429`, `500`, `502`, `503`, `504`, malformed JSON, empty responses, partial outages, retry/idempotency) with mandatory route/browser cleanup.
- WCAG 2.2 AA accessibility coverage (keyboard navigation, focus order/restoration, contrast, landmarks, touch targets, zoom/reflow, reduced motion).
- Configurable workflow options (`mode`, `language`, `reportLevel`, `timeBudget`, `maxHealAttempts`, generated file ownership).
- Automated repository validation script (`scripts/validate.mjs`) and GitHub Actions CI workflow (Ubuntu + Windows).

## [1.0.0] - 2026-12-12
### Added
- Initial release of the 5-in-1 `tanglish-testing-buddy` skill (`SKILL.md` + 5 playbooks in `references/`).
