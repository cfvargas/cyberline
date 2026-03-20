# Spec: Improve README for Open Source

## Purpose
Enhance the cyberline README.md to meet open source project standards, making it visually appealing and easy to follow for end users who want to install and use cyberline as their Claude Code status line.

## Use Cases
- As a developer discovering cyberline, I want to immediately understand what it does (with a visual demo) so I can decide if I want to install it
- As a user, I want clear install/uninstall instructions for my platform so I can get started quickly
- As a user, I want to know the requirements and compatibility so I don't waste time on an unsupported setup
- As a user, I want to see the project's health and license at a glance via badges

## Requirements
- [ ] Add a visual demo section with screenshot/GIF placeholder (path: `docs/images/`) for the user to add later
- [ ] Add badges: license (MIT), shell (POSIX sh), platform compatibility
- [ ] Add a "Requirements" or "Prerequisites" section (Claude Code installed, terminal with 256-color support)
- [ ] Add a "Compatibility" section or note (Linux, macOS, WSL)
- [ ] Improve the structure/flow: hero → demo → features → status levels → install → uninstall → license
- [ ] Keep the README in English
- [ ] Keep the existing content (features, status levels, install methods, uninstall) — reorganize and enhance, don't remove
- [ ] Add a "How it works" brief explanation (status line config in Claude Code settings.json)
- [ ] Keep it concise — target audience is end users, not contributors

## Edge Cases
- What if the user's terminal doesn't support 256 colors? → Mention in requirements
- What if the screenshot images don't exist yet? → Use a placeholder comment or alt text that looks clean even without the image
- What if Claude Code changes the statusLine API? → Link to official Claude Code docs for reference

## Acceptance Criteria

Given the current README.md
When the improved README is applied
Then it contains: badges, demo section, requirements, compatibility info, improved structure

Given a developer visiting the repo for the first time
When they read the README
Then they understand what cyberline does within the first 10 seconds (visual + one-liner description)

Given a user who wants to install cyberline
When they follow the README instructions
Then the install steps are unchanged and still work (quick install + manual install)

Given the README rendered on GitHub
When screenshots are not yet added to docs/images/
Then the README still looks clean (no broken image icons — use a comment or conditional approach)

## Out of Scope
- CONTRIBUTING.md, CODE_OF_CONDUCT.md, or other auxiliary files
- Changing the LICENSE file (already MIT)
- Modifying any shell scripts (cyberline.sh, install.sh, uninstall.sh)
- Adding CI/CD badges (no CI configured yet)
- Internationalization / translations
