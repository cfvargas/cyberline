# Plan: Improve README for Open Source

> Spec: [SPEC.md](./SPEC.md)
> Branch: `feature/improve-readme`
> Complexity: simple

## Architecture Decisions

- **Single file change:** Only `README.md` is modified. No code, no scripts, no config.
- **No tests:** This is a documentation-only task. There is no testable code. Validation is visual (rendered Markdown on GitHub).
- **Image placeholders:** Use an HTML comment + alt text approach so the README renders cleanly even without images. No broken image icons.
- **Badges:** Use shields.io static badges (license, shell, platform). No CI badges per spec.
- **Structure:** Reorganize into: hero → badges → demo → features → status levels → how it works → requirements → install → uninstall → license.

## File Map

| Action | File |
|--------|------|
| Modify | `README.md` |
| Create | `docs/images/` (empty directory with `.gitkeep` for screenshot placeholder) |

## Tasks

### Task 1: Create image placeholder directory

**Type:** implementation
**Files:**
- Create: `docs/images/.gitkeep`

**Steps:**
- [ ] Create `docs/images/` directory with a `.gitkeep` so it's tracked by git

### Task 2: Rewrite README.md

**Type:** implementation
**Files:**
- Modify: `README.md`

**Acceptance Criteria** (from spec):
- Given the README, it contains: badges, demo section, requirements, compatibility, improved structure
- Given a first-time visitor, they understand what cyberline does within 10 seconds
- Given install instructions, they are unchanged and still work
- Given no screenshots in `docs/images/`, the README still looks clean (no broken images)

**Steps:**
- [ ] Add hero section: title + one-liner + ASCII art demo (keep existing)
- [ ] Add shields.io badges: MIT license, POSIX sh, Linux/macOS/WSL
- [ ] Add demo/screenshot section with placeholder (HTML comment explaining where to add a GIF, with clean fallback)
- [ ] Keep Features section, reorganize position
- [ ] Keep Status Levels table, reorganize position
- [ ] Add "How It Works" section (brief: cyberline configures `statusLine` in Claude Code's `settings.json`, link to Claude Code docs)
- [ ] Add "Requirements" section (Claude Code installed, terminal with 256-color support)
- [ ] Add "Compatibility" note (Linux, macOS, WSL)
- [ ] Keep install sections (Quick install + Manual install) unchanged
- [ ] Keep Uninstall section unchanged
- [ ] Keep License section at bottom

## Testing Strategy

No automated tests — this is pure documentation. Validation:
- Review rendered Markdown for correct badge URLs, clean structure, no broken images
- Verify install commands are identical to current README
