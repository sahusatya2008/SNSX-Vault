# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| 1.0.x | Yes |
| < 1.0 | No |

## Reporting a vulnerability

Please **do not** open a public issue for a security vulnerability.

Report privately to the maintainer:

- GitHub: [@sahusatya2008](https://github.com/sahusatya2008)
- Include: affected version, macOS version, reproduction steps, and impact.

You will receive an acknowledgement when the report is reviewed. Please allow time for a fix
before any public disclosure.

## Scope

In scope:

- Cryptographic implementation and key handling
- Authentication bypass (password, Touch ID, Face Unlock)
- Vault data exposure at rest
- Hidden Apps launch gating
- Backup and deletion-protection logic

Out of scope:

- Attacks requiring an already-unlocked vault or kernel-level access
- Social engineering
- Issues in macOS, CryptoKit, Vision, Core ML, or third-party frameworks
- Denial of service against the local machine

## Security label

The distribution build is labeled **“Controlled by Satya Narayan Sahu”** in its bundle metadata
and distribution notice.

## Copyright

© 2026 Satya Narayan Sahu. All rights reserved. Proprietary — no license granted beyond personal
evaluation of the unmodified build.
