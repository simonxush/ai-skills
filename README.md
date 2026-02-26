
# Astro Vue Vapor Tailwind Stack Skill

This skill equips Claude / Copilot with the expert knowledge to build high-performance web applications using the Astro + Vue 3.5 Vapor Mode stack.

## Capabilities
- Scaffolds zero-JS Astro layouts.
- Generates highly optimized, VDOM-free Vue components using Vapor Mode.
- Implements cross-island state management via Nano Stores.
- Applies Tailwind CSS for styling.

## Installation
Copy this entire folder into your project's `.claude/skills/` or `.github/skills/` directory. 
The Agent will automatically detect and trigger it based on the `description` in `SKILL.md`.

## Scripts Included
- `scripts/setup.sh`: Installs required dependencies (nanostores, tailwind).
- `scripts/verify.sh`: Runs TypeScript checks to ensure Vapor components are type-safe.
