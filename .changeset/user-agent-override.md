---
wepub-core: minor
wepub: patch
---

The `publish` builders and `chrome::fetch_access_token` accept a `user_agent` option that overrides the `User-Agent` header. The default is now `wepub-core/<version>`, and the `wepub` command sends `wepub/<version>` with its own version instead of the library's.
