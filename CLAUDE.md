# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

S27 Ops is the bakery's internal app: recipe library, weekly menu, grocery list and pricer. README.md covers setup, deploy and auth.

## Commands

- `npm run dev` serves on port 5180. Without Supabase keys in `.env` it runs in demo mode: seed data, in memory, nothing saved.
- `npm run build` type-checks (`tsc -b`) and builds to `dist/`. It is the only automated check; there is no linter or test suite. It also rewrites the tracked `tsconfig.tsbuildinfo`, so leave that out of unrelated commits.
- `npm run seed` writes to the Supabase project in `.env` using the service-role key. It upserts by ID, so on a live database it resets prices, labor, margins, bakery settings and packaging kits to the seed values, and replaces recipe lines.
- `npm run import:legacy` regenerates `src/data/seed.ts` from the gitignored Excel workbook. Recipes added since the import exist in `seed.ts` but not in the importer, so running it drops them.

## Architecture

Raw ingredients make up components (sub-recipes), components make up menu items, and the current menu lists batches of menu items. Grocery lists and price quotes are derived from these on the fly, never stored.

- `src/repo/Repository.ts` is the only data interface. `AppState` picks `SupabaseRepository` or `MemoryRepository` depending on whether keys are set. A new operation has to go in all three.
- `AppState` loads the whole dataset with `loadAll()`. Pages read it from `useApp()`, call `repo`, then `refresh()`. A Realtime change to any public table also triggers a debounced reload.
- `src/domain/` holds the calculations as pure functions. `aggregate.ts` has grocery totals and `quoteMenuItem`; `scaling.ts` scales kitchen quantity text.
- `SupabaseRepository.ts` maps snake_case rows to the camelCase types in `src/domain/types.ts`. A new column needs the type, the mappers, `schema.sql`, a migration and the seed paths (`scripts/seed.ts` and `seedStarterData`).

## Domain rules

- Quantities live in the ingredient's `baseUnit` (`g`, `count` or `tsp`), in the matching column of the component line. `qtyText` is display only. 1 Tbsp is stored as 3 tsp.
- Menu quantity means batches, not units. Component demand is summed across menu items, then rounded up once.
- For labor, margin and discount, `null` and `0` differ. Null margin or discount inherits the bakery default. Null labor uses 0.7 h for cookies and bars, otherwise $0 with a warning. Zero is deliberate.
- `quoteMenuItem` ends with a Venmo fee gross-up that the README's pricing formula leaves out.
- `subYield` (slices) applies only to `cake` and `pie` items with `yieldAmount` 1. It changes per-unit retail and packaging counts.
- `name` is internal and `brandName` is what customers see.

## Database

`supabase/schema.sql` is the full schema for a fresh project. Changes to the live database ship as `supabase/migration_*.sql` files that the owner runs by hand in the Supabase SQL editor, not with `db push`. Keep `schema.sql` in step.

The public site (`sweetery27-site`) calls the `get_public_market_menu` function with the anonymous key to show items with `publish_to_site` set. Changing its columns can break that site. Every other table requires sign-in.

## Weekly market menu

For recipe PDFs or a market lineup, follow `.cursor/skills/weekly-market-menu/SKILL.md`. Each week's recipes go in both `src/data/seed.ts` and a new migration, despite the "do not edit by hand" header in `seed.ts`.
