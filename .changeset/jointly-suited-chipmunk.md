---
wepub: minor
---

Remove the shell and PowerShell installers and the checksum files from the releases. The release archives are now named `wepub-v<version>-<target>.tar.gz` (`.zip` on Windows) with the binary at the root of the archive, their attestations are signed by `.github/workflows/release.yml`, and releases are tagged `v<version>` only.
