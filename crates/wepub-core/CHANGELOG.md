# wepub-core

## 1.3.0

### Minor Changes

- The `publish` builders and `chrome::fetch_access_token` accept a `user_agent` option that overrides the `User-Agent` header. The default is now `wepub-core/<version>`, and the `wepub` command sends `wepub/<version>` with its own version instead of the library's.

## 1.2.0

### Minor Changes

- Update jsonwebtoken to v12. An empty Firefox Add-ons API secret is now reported as an error before any request is sent, and `WepubError` gains the `FirefoxJwt` variant for this case.

## 1.1.0

### Minor Changes

- Bump MSRV to 1.89.0, required by uuid@1.27.0

## 1.0.2

### Patch Changes

- Fix `wepub edge` failing at the submit step with `[56] Failure when receiving data from the peer` when no notes are given. The request now sends `Content-Length: 0` instead of omitting the header, which the Edge Add-ons API rejected.
