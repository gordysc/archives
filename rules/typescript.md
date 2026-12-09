---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.svelte"
  - "**/package.json"
---

# TypeScript / Web conventions

- **Package manager:** pnpm only (`pnpm install`, `pnpm add`, `pnpm dlx`, `pnpm run`) — never npm or yarn. Never run `npm install`; if a `package-lock.json` appears, delete it.
- **JSDoc:** thorough JSDoc on all TypeScript — functions, types, exported members — with `@param`, `@returns`, `@throws`, `@example` where applicable.
- **Single responsibility:** keep components small and focused; split large components into smaller composable pieces.
- **File naming:** component and module file names are kebab-cased (e.g. `user-profile.tsx`, `user-profile.svelte`).
- **Styling:** Tailwind CSS utility classes exclusively — never `<style>` blocks or inline `style` attributes.
- **Animations:** minimize animations; only transitions that convey meaningful state change.
- **No empty placeholders:** never create empty placeholder files — add a file when it gains content.
