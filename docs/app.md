# App

Facts of this app, no rules (those are in `AGENTS.md`, `CLAUDE.app.md` and the ADRs in `docs/adr/`). Every session loads this file:
keep it short and update it in the PR that changes a fact.

## What the app is

A trial of kit updates, without users: one table (`trial_labels`) and one screen (`/proef`).

## Provider and host

No ADR yet.

## Roles

Registry: `src/shared/roles.ts`; permissions per role: `src/shared/permissions.ts`.

## Terms

None yet.

## Own commands and pitfalls

- A new clone: `scripts/bootstrap.sh` once (toolchain, packages, git hooks), then `pnpm dev`.
