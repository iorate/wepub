---
wepub: patch
---

The setup action now retries a download that fails with a transient error. It now installs the binary into the runner's temporary directory instead of the tool cache, so every run of the action downloads the archive and verifies its build provenance.
