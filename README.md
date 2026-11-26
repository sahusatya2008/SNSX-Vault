# SNSX Vault

**SNSX Vault** is a macOS encrypted vault app for secure local file storage with authentication-gated access.

> **Label:** Controled by Satya Narayan Sahu  
> **Copyright © 2026 Satya Narayan Sahu. All Rights Reserved.**

## Demo

| Unlock | Vault |
|---|---|
| ![Unlock](screenshots/unlock.png) | ![Vault](screenshots/vault.png) |

## Tech Stack

| Layer | Technology |
|---|---|
| Platform | macOS (Apple Silicon / arm64) |
| Language | Swift |
| UI | AppKit (Cocoa) |
| Auth | LocalAuthentication (Touch ID / Biometrics) |
| Crypto | CryptoKit / AES-256-GCM design |
| Storage | Local encrypted vault container (hidden from Finder) |
| Packaging | Native `.app` bundle, ad-hoc signed |

## Workflow

```mermaid
flowchart LR
    A[Launch App] --> B{Setup Complete?}
    B -- No --> C[Setup: Password / Touch ID]
    C --> D[Initialize Vault]
    B -- Yes --> E[Authenticate]
    E -->|Success| F[Vault UI]
    E -->|Fail| E
    F --> G[Import / Folder / Export / Delete]
    G --> H[AES-256 Encrypted Local Storage]
```

## Security

```mermaid
flowchart TD
    U[User] -->|Touch ID / Password| AUTH[LocalAuthentication]
    AUTH -->|Verified| VAULT[Vault Access]
    VAULT --> ENC[AES-256-GCM Encryption]
    ENC --> STORE[Hidden Local Storage]
    STORE --> FS[~/Library/Application Support - not exposed in Finder]
```

- Authentication required before vault access.
- Encrypted storage design for protected files.
- Vault data kept hidden from normal Finder browsing.
- App copy distributed here is watermarked and protected.

## Restrictions & Legal

- **Proprietary software.** All rights reserved by **Satya Narayan Sahu**.
- **No editing, copying, modification, reverse engineering, redistribution, or commercial use** is permitted.
- Source in this repository is intentionally protected/obfuscated for IP protection.
- The distributed app is labeled: **Controled by Satya Narayan Sahu**.
- Unauthorized use may result in legal action.

## Ownership

**Copyright © 2026 Satya Narayan Sahu.**  
Controlled by **Satya Narayan Sahu**.
