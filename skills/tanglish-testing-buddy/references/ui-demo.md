# Skill 5: UI/Mobile Polish Sweeper & PR Demo Video Recorder

## Workflow
1. **Multi-Viewport & Theme Audit:**
   - Test both Desktop (`1280x720`) and Mobile (`390x844`) viewports via `resize`.
   - Check dark mode (`set-color-scheme dark`), reduced motion (`set-reduced-motion`), accessibility tree (`snapshot`), and `console` errors.
   - Capture screenshots of any overlapping text, horizontal overflow, or clipped buttons.
2. **Annotated PR Demo Video Recording:**
   - Inspect `git diff` (if inside a git repo) or follow the user's target flow.
   - Start recording (`video-start`), add chapter markers (`video-chapter`) before key actions, highlight interactions, and stop (`video-stop`).
   - Output the saved video path, chapter timestamps, and a ready-to-paste GitHub PR Markdown summary.
