# The Designer — Skill for Claude Code

Context-aware frontend design guidance that produces distinctive interfaces, not generic AI slop.

## What Makes This Different

**Context-Aware**: Automatically applies different rules for marketing sites vs dashboards/apps.

| Context | Marketing Site | Dashboard/App |
|---------|---------------|---------------|
| Hero sections | Yes, dramatic | No, straight to data |
| Whitespace | 60%+ | 30-40% |
| Card grids | Never for features | Yes, for widgets |
| Decorative visuals | Yes | No |
| Typography | Dramatic display | Functional, readable |

**Anti-AI-Slop**: Explicitly bans the hallmarks of generic AI design:
- No purple gradients on white
- No Inter/Roboto/Arial
- No feature card grids (on marketing sites)
- No icons in circles
- No animation on everything

## Installation

### Via skills.sh (recommended)

```bash
npx skills add potatoman03/the-designer
```

### Via curl

```bash
curl -fsSL https://raw.githubusercontent.com/potatoman03/the-designer/main/skills.sh | bash
```

### Manual installation

```bash
git clone https://github.com/potatoman03/the-designer.git
cd the-designer
chmod +x skills.sh
./skills.sh
```

### Manual copy

Copy `SKILL.md` to `~/.claude/skills/the-designer.md`

## Uninstall

```bash
./skills.sh --uninstall
```

Or manually delete `~/.claude/skills/the-designer.md`

## What It Does

### For Marketing Sites / Landing Pages
- Requires "Five Commitments" (Story, Tension, Signature, Material, Gesture)
- Enforces 2-3 color palettes, no gradients
- Demands distinctive typography (bans generic fonts)
- Encourages interactive/generative visuals for brand moments
- 60%+ whitespace, editorial layouts, numbered lists

### For Dashboards / Admin Panels / Apps
- Skips the ceremony — gets straight to building
- High information density (30-40% whitespace)
- Card grids ARE appropriate for widgets
- Functional typography, not dramatic
- Minimal animation, data-first layout

### Technical Requirements
- Explicit `.btn-primary`, `.btn-secondary` classes with `!important` colors
- Safe Tailwind v4 @theme variable naming (no `--spacing-*`)
- Texture overlays with `z-index: -1`
- Google Fonts in index.html with preconnect
- `prefers-reduced-motion` respected

## Example Prompts

```
"Build a landing page for a SaaS product"
→ Applies marketing site rules (Five Commitments, editorial layout, signature moment)

"Create an admin dashboard for a moderation bot"
→ Applies dashboard rules (data density, card widgets, functional design)
```

## Files

```
.
├── skills.sh       # Installer script
├── SKILL.md        # Full skill document
├── README.md       # This file
└── LICENSE.txt     # MIT license
```

## Version

5.0.0 — Context-aware (marketing vs dashboard), generalized visual guidance

## License

MIT
