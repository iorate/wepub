---
wepub: minor
---

The npm package `@iorate/wepub` now gets the binary from an optional dependency for the platform (`@iorate/wepub-<os>-<arch>`) instead of downloading it from the GitHub release when it is installed. It no longer has an install script, so it also works where package managers do not run them.
