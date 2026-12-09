---
paths:
  - "**/*.tsx"
  - "**/*.jsx"
---

# React conventions

- **Components & exports:** use plain function declarations (`export function UserProfile({ ... }: UserProfileProps)`) with named exports — never `React.FC` / `FC`, and avoid default exports unless a router or bundler requires one. Define props with an explicit `interface` or `type`.
- **React 19 patterns:** accept `ref` directly as a regular prop — never wrap components in `forwardRef`. Avoid premature `useMemo`, `useCallback`, and `React.memo` unless profiling proves a bottleneck or referential stability is required by an external API.
- **Derived state & `useEffect`:** compute derived values during render — never mirror props or state with `useState` + `useEffect`, and never trigger event-driven work inside effects. Reserve `useEffect` strictly for synchronizing with external systems (subscriptions, DOM APIs, timers), and always return a cleanup function.
- **Component & hook boundaries:** keep JSX components thin and presentation-focused; extract non-trivial state, data orchestration, and side effects into custom hooks (`use-*.ts`). Prefer component composition (`children` / slot props) over deep prop drilling or unnecessary context.
- **Server state:** use TanStack Query (`useQuery` / `useMutation`) for server state — never fetch data manually inside `useEffect`. Co-locate query keys and query/mutation hooks in the owning feature slice.
- **Forms & validation:** use React Hook Form with Zod (`@hookform/resolvers/zod`); keep Zod schemas in the feature slice's `schema.ts`.
- **Rendering & keys:** never use array indices as `key` on dynamic or reorderable lists — use stable domain IDs. Guard numeric conditional renders explicitly (`items.length > 0 && ...`) rather than `items.length && ...` so `0` is never rendered.
- **Vertical-slice structure:** organize app code by feature in `src/features/<domain>/` (e.g. `auth`, `accounts`), aliased as `@features` in `tsconfig.json` and `vite.config.ts`. Each slice holds only the files it needs: `schema.ts` (Zod schemas), `types.ts` (domain types), `api.ts` (API calls), `queries.ts` (TanStack Query keys/hooks), `hooks/`, `components/`. A `shared` slice holds cross-feature UI such as the app shell. Cross-slice imports go through `@features/...`; within a slice use relative paths.
- **Infrastructure & routes:** keep `src/lib/` for infrastructure only — ShadCN primitives in `src/lib/components/ui` (or `src/components/ui` if already configured by shadcn), generic utils/hooks, and API/query client setup. Routes (`src/routes/` or `src/pages/` for React Router / TanStack Router) stay thin and compose feature slices.
