<!-- markdownlint-disable -->

# Hardening Report: ammaraskar--sphinx-action/0.2

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **ammaraskar--sphinx-action/0.2** was hardened automatically. 2 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### unpinned-uses (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The Dockerfile uses a mutable base image tag `FROM python:3-slim` without a SHA digest. This means the base image can change at any time, creating a supply-chain risk. It should be pinned to a specific SHA digest, e.g. `FROM python:3-slim@sha256:<64-hex-char-digest>`.

Locations:

- `Dockerfile:1`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed Dockerfile without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/Dockerfile b/Dockerfile
index cf51fc0..9172e8a 100644
--- a/Dockerfile
+++ b/Dockerfile
@@ -1,4 +1,4 @@
-FROM python:3-slim
+FROM python:3-slim@sha256:d7a925f9eb9639a93e455b9f12c167569358818c0f62b51b88edbc8fcf34c421 # 3-slim
 
 LABEL "maintainer"="Ammar Askar <ammar@ammaraskar.com>"
 

```

Locations:

- `Dockerfile`

## Iteration Notes

### Iteration 1

**Fixes applied:** unpinned-uses, prior-fix

**Notes:**

Pinned the Dockerfile base image to the digest the registry returned for python:3-slim: FROM python:3-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e. The tag stays inline. I left out the trailing '# 3-slim' comment the previous patch added, because Dockerfile instructions don't allow end-of-line comments. This digest is not the one the previous harden used (d7a925...), because the tag has moved since then.

