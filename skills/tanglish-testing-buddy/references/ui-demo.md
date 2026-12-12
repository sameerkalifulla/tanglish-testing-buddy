# Skill 5: UI/Mobile, Accessibility (WCAG) & PR Demo Recorder

## 1. Multi-Viewport & Theme Audit
- Test Desktop (`1280x720`) and Mobile (`390x844`) viewports via `resize`.
- Check dark mode (`set-color-scheme dark`), reduced motion (`set-reduced-motion reduce`), and `console` errors.
- Verify no horizontal overflow (`scrollWidth <= innerWidth`), clipped buttons, or overlapping text.

## 2. Accessibility & UX Coverage (WCAG 2.2 AA)
Run these checks and record every violation with its **WCAG Success Criterion** (not just a screenshot):
- **Keyboard-Only Navigation (`2.1.1 Keyboard`):** Tab through all interactive controls; ensure everything reachable by mouse works via `Enter`/`Space`/`Escape`.
- **Focus Order & Visibility (`2.4.3 Focus Order`, `2.4.7 Focus Visible`):** Confirm logical tab order and visible focus rings.
- **Focus Restoration (`2.4.3`):** When closing a modal, drawer, or dropdown, verify focus returns to the trigger element.
- **Labels & Landmarks (`1.3.1 Info and Relationships`, `4.1.2 Name, Role, Value`):** Inspect accessibility tree (`snapshot`) for missing button/input labels, `<main>`/`<nav>` landmarks, and heading hierarchy.
- **Color Contrast (`1.4.3 Contrast Minimum`):** Flag low-contrast text or disabled-looking active controls in both light and dark modes.
- **Touch Targets (`2.5.8 Target Size Minimum`):** Check mobile interactive targets are at least `24x24` CSS px (ideally `44x44`) with adequate spacing.
- **Zoom & Reflow (`1.4.4 Resize Text`, `1.4.10 Reflow`):** Check layout at `320px` width / `200%` zoom for text clipping or horizontal scrolling.
- **Reduced Motion (`2.3.3 Animation from Interactions`):** Verify animations respect `prefers-reduced-motion: reduce`.

## 3. Annotated PR Demo Video Recording
- Inspect `git diff` (if inside a git repo) or follow the user's target flow.
- Record with `video-start`, `video-chapter`, and `video-stop` (keep under 45 seconds).
- Output the saved video path, chapter timestamps, and a ready-to-paste GitHub PR Markdown summary.
