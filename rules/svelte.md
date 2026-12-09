---
paths:
  - "**/*.svelte"
  - "**/+*.ts"
  - "**/svelte.config.*"
---

# Svelte / SvelteKit conventions

- **SvelteKit structure — vertical slices:** organize app code by feature in `src/features/<domain>/` (e.g. `auth`, `accounts`), aliased as `$features` (add `alias: { $features: "./src/features" }` to the SvelteKit config). Each slice holds only the files it needs: `schema.ts` (zod form schemas), `types.ts` (domain types), `api.ts` (API calls), `components/`. A `shared` slice holds cross-feature UI such as the app shell. Cross-slice imports go through `$features/...`; within a slice use relative paths.
- **Infrastructure (`$lib`):** keep `$lib` for infrastructure only — ShadCN primitives in `$lib/components/ui`, generic utils/hooks in `$lib`, server-only code in `$lib/server` (or `*.server.ts` inside a slice) so SvelteKit's server-only guard applies.
- **Thin routes:** routes stay thin and import from feature slices.
