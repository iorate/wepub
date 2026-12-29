# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository.

## Project Overview

`wepub` is a CLI to publish browser extensions to Chrome Web Store, Firefox Add-ons, and Edge Add-ons.

## Verifying Changes

After editing, run `cargo fmt`, `cargo clippy --all-targets -- -D warnings`, and `cargo test`.

## Coding Style

Within a file, what is more visible comes first.

- Public types come before the main struct and its `impl`, and internal types and private functions after them.
- In `mod tests`, the tests come in the order of the methods they cover, and the helper functions come last.
- Write a `///` doc comment only on a `pub` item.

## Changesets

Add a changeset for a change that users can see, and for no other change. Users are the people who run the `wepub` binary, the developers who depend on the `wepub-core` library, and the workflows that use the setup action (`iorate/wepub/setup`).

When a change to `wepub-core` is also visible to the users of `wepub`, name both packages in one changeset. changesette does not bump a dependent on its own.

## Handling secrets

Prevent secret leakage.

Authentication headers and the request/response bodies of credential-exchange endpoints (e.g. OAuth token refresh) carry secrets and must not be logged.
