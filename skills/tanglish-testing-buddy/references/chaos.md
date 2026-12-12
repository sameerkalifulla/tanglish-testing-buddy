# Skill 4: Zero-Backend Chaos & Network Resilience Tester

## Workflow
1. **API Failure Simulation (`route`):** Intercept key API endpoints using `playwright-cli` `route` to return `500 Internal Server Error`, `429 Rate Limit`, or empty JSON `[]` and verify the UI shows a friendly error message instead of crashing to a blank screen.
2. **Offline & Slow Network Check:** Toggle network state (`network-state-set`) to offline mid-action (such as form submit or checkout) and check whether user input is preserved or duplicated.
3. **Rapid Interaction Stress:** Test double-clicking submit buttons and browser Back/Refresh navigation during pending requests.
4. **Report:** Summarize resilience gaps in Tanglish with screenshots and recommended frontend error-handling fixes.
