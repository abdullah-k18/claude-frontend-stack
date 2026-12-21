# Claude Frontend Stack

My reproducible Claude Code setup for frontend, UI/UX, design systems, and advanced web animation.

## What this gives Claude

- Strong UI/UX and design-system guidance
- Anti-generic frontend taste and cleanup of AI-looking UI
- Brand/design guidance
- Animated React components
- Advanced animation orchestration
- Clerk frontend/backend patterns
- References for 3D, scroll storytelling, and visual styles

## Installed stack

### Design
- ui-ux-pro-max
- design-taste-frontend (opt-in, see below)
- [hallmark](https://github.com/Nutlope/hallmark): design rules for new pages
- [unslop](https://github.com/heydamir/unslop): fixes AI-looking UI
- [astryx](https://github.com/meta/astryx): Meta's design system (beta), skill plus CLI
- design
- brand
- design-system
- ui-styling
- banner-design
- slides

### UI and animation
- aceternity-ui
- [hairline](https://github.com/lucasmarkes/hairline): `/hairline-create`, `/hairline-adopt`
- [21st MCP](https://21st.dev/mcp) (formerly Magic MCP): component and animation search
- Motion AI Kit
- advanced-web-animation (custom)

### Clerk
- clerk-setup
- clerk-cli
- clerk-custom-ui
- clerk-nextjs-patterns
- clerk-backend-api
- clerk-orgs
- clerk-webhooks
- clerk-testing

### Reference resources
- DesignPrompts.dev: visual styles and creative direction
- Motion Primitives: reusable Motion components
- Animmaster Lib: animation patterns and inspiration
- Watermelon UI: UI/MCP resource
- img2threejs: image-to-Three.js experiments

## New machine setup

Install Node.js (22.13 or later, needed by the Astryx CLI), npm, git and Claude Code first.

Then:

```bash
git clone https://github.com/abdullah-k18/claude-frontend-stack.git
cd claude-frontend-stack
chmod +x install.sh update.sh backup.sh restore.sh scripts/verify.sh
./install.sh
```

`design-taste-frontend` is skipped by default. One scanner on [skills.sh](https://skills.sh/Leonxlnx/taste-skill) rates it Critical Risk, and it adds a hook that runs its own script. To install it anyway:

```bash
INCLUDE_TASTE=1 ./install.sh
```

21st.dev needs a sign-in before Claude can use it. The installer offers this at the end; you can also run it any time:

```bash
claude mcp login 21st
```

On a machine without a browser, add `--no-browser`. Some 21st features use paid credits.

Then run the interactive tools once if needed:

```bash
npx motion-ai
claude mcp add --transport http watermelon-ui https://mcp.watermelon.sh/mcp
```

Check everything:

```bash
./scripts/verify.sh
```

Restart Claude Code afterwards.

## How to prompt Claude

Keep prompts simple. Describe **what you want**, then let the skills choose the implementation.

### Normal website

> Build a modern landing page for [business]. Make it feel premium and distinctive, not like a generic template.

### Colorful / playful

> Build this with a playful, colorful visual direction. Use strong illustrations, typography, and tasteful motion.

### Advanced animation

> Make this section feel cinematic with scroll-driven storytelling. Use the appropriate animation technology and keep mobile performance in mind.

### 3D

> I want an interactive 3D hero. Use Three.js/R3F only where it adds real value and provide a sensible mobile fallback.

### Let Claude choose

> First inspect the project and decide the visual direction, components, and animation technology. Then implement it.

## Animation rule of thumb

Use the simplest tool that fits:

CSS → Motion → Motion Primitives/Aceternity → GSAP/ScrollTrigger → Three.js/WebGL

Do not use every tool on every project.

## Updating

```bash
./update.sh
```

## Backing up

```bash
./backup.sh
```

Restore:

```bash
./restore.sh /path/to/claude-skills-backup.tar.gz
```

## Important

This repo does **not** store:
- API keys
- MCP tokens
- Claude credentials
- machine-specific Claude configuration
- `~/.claude` or `~/.agents` contents

It stores the reproducible installation instructions and our custom skill.

The other skills are third-party and are installed from their latest version. Skills run with full agent permissions, so review them when they change.

## Resources

- https://www.designprompts.dev/
- https://motion-primitives.com/
- https://animmasterlib.dev/
- https://ui.watermelon.sh/
- https://github.com/img2threejs/img2threejs
