<div align="center">

<img src="screenshots/lock-screen.png" width="760" alt="SNSX Vault lock screen — master password, Touch ID and Face Unlock" />

# SNSX Vault

### Encrypted, local-first file management for macOS.

**Master password · Touch ID · on-device Face Unlock**

[![Platform](https://img.shields.io/badge/platform-macOS%2014%2B-111827?style=for-the-badge&logo=apple&logoColor=white)](#compatibility)
[![Encryption](https://img.shields.io/badge/encryption-AES--256--GCM-0f766e?style=for-the-badge)](#encryption--key-hierarchy)
[![Auth](https://img.shields.io/badge/auth-password%20%C2%B7%20Touch%20ID%20%C2%B7%20Face-1d4ed8?style=for-the-badge)](#authentication)
[![License](https://img.shields.io/badge/license-proprietary-b91c1c?style=for-the-badge)](#restrictions--legal)

**Controlled by Satya Narayan Sahu**  
© 2026 Satya Narayan Sahu. All rights reserved. **Proprietary — no license granted.**

[Download](#download) · [Product tour](#product-tour) · [Security](#security-model) · [Architecture](#architecture) · [Restrictions](#restrictions--legal)

</div>

---

> **Distribution notice**
>
> This public repository ships a **protected distribution** of SNSX Vault. The application, source snapshot, screenshots, diagrams, and documentation are proprietary. No permission is granted to edit, reuse, reverse engineer, redistribute, sublicense, or commercialize any part of this project. See [Restrictions & legal](#restrictions--legal).

## Contents

| | |
|---|---|
| [Overview](#overview) | What SNSX Vault is and who it is for |
| [Product tour](#product-tour) | Animated walkthrough and screenshots |
| [Feature highlights](#feature-highlights) | The complete capability set |
| [Tech stack](#tech-stack) | Platform, frameworks, and cryptography |
| [Architecture](#architecture) | Component and data-flow diagrams |
| [Authentication](#authentication) | Password, Touch ID, and Face Unlock |
| [Flow control](#flow-control) | Vault lifecycle and operation state machines |
| [Encryption & key hierarchy](#encryption--key-hierarchy) | How keys are derived and used |
| [Storage layout](#storage-layout) | What is written to disk |
| [Security model](#security-model) | Controls, guarantees, and limits |
| [Threat model](#threat-model) | What is protected — and what is not |
| [Workflows](#workflows) | Import, export, backup, deletion protection |
| [Privacy](#privacy) | No network, no analytics, no telemetry |
| [Download](#download) | Release, compatibility, installation |
| [Source protection](#source-protection) | Why the public source snapshot is unreadable |
| [Release notes](#release-notes) | v1.0.0 |
| [Restrictions & legal](#restrictions--legal) | License, watermark, and copyright |
| [Ownership](#ownership) | Author and contact |

---

## Overview

**SNSX Vault** is a native macOS application for storing private files, projects, and even applications inside an encrypted workspace that is separate from Finder. It is built for people who want their documents to remain unreadable at rest, invisible to casual browsing, and accessible only after an explicit authentication step.

The product is deliberately local-first:

- **No cloud account. No sync service. No telemetry.**
- **No recovery backdoor.** The master password is the root of the encryption key.
- **No dependence on Finder.** The vault is its own private file manager.
- **No hidden background network calls.** Face recognition and encryption run on-device.

SNSX Vault is designed around one principle: *the vault should be useless to anyone who does not hold the key.*

## Product tour

![SNSX Vault UI walkthrough](screenshots/demo.gif)

<p align="center"><em>UI walkthrough — lock screen, onboarding, encrypted workspace, hidden apps, and storage controls.</em></p>

### Screenshots

<table>
  <tr>
    <td width="50%" align="center">
      <img src="screenshots/lock-screen.png" alt="Lock screen with master password, Touch ID and Face Unlock" /><br />
      <sub><b>Three ways in.</b> Master password, Touch ID, or on-device Face Unlock.</sub>
    </td>
    <td width="50%" align="center">
      <img src="screenshots/onboarding.png" alt="Security onboarding" /><br />
      <sub><b>Security before trust.</b> The onboarding explains the encryption model up front.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="screenshots/vault.png" alt="Encrypted file manager" /><br />
      <sub><b>Private file manager.</b> Separate from Finder, with encrypted names and opaque payloads.</sub>
    </td>
    <td width="50%" align="center">
      <img src="screenshots/hidden-apps.png" alt="Hidden Apps view" /><br />
      <sub><b>Hidden apps.</b> Applications disappear from Finder, Launchpad, and Spotlight.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="screenshots/settings.png" alt="Storage and maintenance settings" /><br />
      <sub><b>Integrity and recovery.</b> Verify the vault, create encrypted backups, restore safely.</sub>
    </td>
    <td width="50%" align="center">
      <img src="screenshots/face-unlock-badge.png" alt="Face Unlock enabled badge" /><br />
      <sub><b>Face Unlock On.</b> A glance unlocks the vault; the password remains the root of trust.</sub>
    </td>
  </tr>
</table>

## Feature highlights

| Capability | What it does |
|---|---|
| **AES-256-GCM encryption** | Every file payload is encrypted with authenticated encryption before it touches disk. |
| **PBKDF2-SHA256 key derivation** | The master password is stretched with 310,000 iterations and a random salt. |
| **Master password** | Minimum 12 characters, verified against an encrypted key-check payload. |
| **Touch ID** | Optional convenience unlock through LocalAuthentication; the device-bound key is stored in the Keychain and the vault key is released only after a successful biometric check. |
| **Face Unlock** | On-device enrollment and matching with Vision + Core ML; three consecutive matches plus blink liveness are required. |
| **Encrypted metadata** | Filenames, paths, and folder structure are encrypted; payloads use opaque identifiers. |
| **Move-to-vault import** | The source file is overwritten and removed after the encrypted copy is committed. |
| **Private file manager** | All Files, Recent, Favorites, Projects, Tags, Trash, and Storage views. |
| **Project workspaces** | Group related files into private projects inside the vault. |
| **Hidden apps** | Move a `.app` into the vault so it disappears from Finder, Launchpad, and Spotlight. |
| **Auto-lock** | Configurable idle timeout (1/5/15/30 minutes or never); locking clears the in-memory key. Closing the window quits and locks. |
| **Encrypted backups** | Encrypted vault backups (`.macvault`) with restore support; hidden apps and temporary previews are excluded. |
| **Deletion protection** | Optional guardian that challenges deletion and writes an encrypted vault backup to Downloads. |
| **Deletion recovery** | Optional recovery phrase verified through a PBKDF2 digest; never stored in plaintext. |
| **Native SwiftUI UI** | A macOS-native interface with no Electron, no web runtime, and no third-party analytics. |

### Authentication at a glance

| Method | Implementation | Notes |
|---|---|---|
| **Master password** | PBKDF2-SHA256 (310,000 iterations) → key-check verification | Root of trust; cannot be reset |
| **Touch ID** | LocalAuthentication + Keychain (`WhenUnlockedThisDeviceOnly`) | Device-bound Keychain copy; vault key released only after a successful check |
| **Face Unlock** | Vision + SFace Core ML embeddings + blink liveness | 5 enrollment frames; 3 consecutive matches to unlock |

## Tech stack

| Layer | Technology |
|---|---|
| **Platform** | macOS 14 Sonoma or later · Apple Silicon (arm64) |
| **Language** | Swift 5 |
| **UI** | SwiftUI + AppKit integration |
| **Cryptography** | Apple CryptoKit — AES-256-GCM · PBKDF2-SHA256 |
| **Key storage** | macOS Keychain Services |
| **Biometrics** | LocalAuthentication · AVFoundation camera pipeline |
| **Face recognition** | Vision · Core ML · bundled SFace model (128-dimensional embeddings) |
| **Metadata** | SQLite |
| **Packaging** | Native `.app` bundle · ad-hoc signed distribution build |
| **Dependencies** | No third-party analytics, ad SDKs, or network frameworks |

## Architecture

```mermaid
flowchart TB
    subgraph UI["SwiftUI presentation"]
        LOCK[Lock screen]
        ONB[Onboarding]
        FILES[File manager]
        HIDDEN[Hidden Apps]
        SET[Settings]
    end

    subgraph CORE["Core services"]
        STATE[AppState]
        AUTH[AuthManager]
        FACE[FaceAuthManager]
        VAULT[VaultManager]
        CRYPTO[CryptoEngine]
        KDF[KeyDerivation]
        DB[(DatabaseManager<br/>SQLite metadata)]
        FM[FileManagerService]
        HASTORE[HiddenAppsStore]
        BACKUP[BackupManager]
        GUARD[DeletionProtection]
    end

    subgraph OS["macOS security services"]
        LA[LocalAuthentication]
        KC[Keychain]
        VISION[Vision + Core ML]
        CAM[AVFoundation camera]
    end

    subgraph DISK["Encrypted vault on disk"]
        MANIFEST[vault.json]
        SALT[salt.bin]
        KEYCHECK[keycheck.bin]
        OBJECTS[objects/<br/>opaque encrypted payloads]
        META[metadata.db]
        FACEENC[faceauth.bin]
        HAPPS[HiddenApps/]
    end

    LOCK --> AUTH
    ONB --> VAULT
    FILES --> VAULT
    HIDDEN --> HASTORE
    SET --> BACKUP
    SET --> GUARD
    AUTH --> KDF
    AUTH --> LA
    AUTH --> KC
    FACE --> VISION
    FACE --> CAM
    FACE --> KC
    VAULT --> CRYPTO
    VAULT --> DB
    VAULT --> FM
    VAULT --> HASTORE
    CRYPTO --> OBJECTS
    KDF --> MANIFEST
    KDF --> KEYCHECK
    DB --> META
    FACE --> FACEENC
    HASTORE --> HAPPS
    SALT --> KDF
```

### Design principles

1. **Encrypt before persistence.** Plaintext never becomes a vault object.
2. **Separate authentication from data access.** A successful unlock releases a key; it does not expose files by itself.
3. **Keep the root key in memory only.** Convenience copies are device-bound Keychain items, not plaintext files.
4. **Make the UI honest.** The onboarding explains the limits, including the absence of a recovery backdoor.
5. **Fail closed.** A wrong password, failed biometric, or interrupted operation leaves the vault locked.

## Authentication

### Master password

```mermaid
sequenceDiagram
    autonumber
    actor User
    participant App as SNSX Vault
    participant KDF as PBKDF2-SHA256
    participant Vault as VaultManager
    participant Disk as vault.json + keycheck.bin

    User->>App: Enter master password
    App->>KDF: password + random salt + 310,000 iterations
    KDF-->>App: 256-bit candidate key
    App->>Disk: Read encrypted key-check payload
    App->>Vault: Decrypt and verify
    alt verification succeeds
        Vault-->>App: Unlocked; key held in memory
    else verification fails
        Vault-->>App: Remain locked
    end
```

### Touch ID

Touch ID is an optional convenience gateway, never a replacement for the master password:

- The device-bound convenience key is stored in the login Keychain as a generic-password item with `kSecAttrAccessibleWhenUnlockedThisDeviceOnly`.
- `LAContext.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, …)` performs the LocalAuthentication check.
- The vault key is released only after a successful policy evaluation; on failure the master password remains available.
- Disabling Touch ID deletes the stored key.

### Face Unlock

```mermaid
sequenceDiagram
    autonumber
    actor User
    participant Cam as Camera
    participant Face as FaceAnalyzer
    participant Model as SFace (Core ML)
    participant Auth as FaceAuthManager
    participant KC as Keychain

    User->>Cam: Look at the camera + blink
    Cam->>Face: Frames (~13 fps analysis)
    Face->>Face: Detect face, eyes, lighting, sharpness
    Face->>Model: Extract 128-d embedding
    Model-->>Auth: Embedding
    Auth->>Auth: Compare with encrypted templates
    alt 3 consecutive matches + natural blink
        Auth->>KC: Release template key + vault key
        Auth-->>Cam: Unlock
    else no match or no blink
        Auth-->>Cam: Deny; stay locked
    end
```

**Enrollment**

- Five frames are captured at different head angles.
- Each frame is checked for size, lighting, sharpness, a single face, and visible eyes.
- Only the resulting **128-dimensional embeddings** are stored — never the photos.
- Templates are encrypted with a random template key held in the Keychain.
- Recognition runs entirely on-device through Vision and Core ML.

**Liveness**

- Unlocking requires three consecutive frames with a best-of-5 cosine similarity at or above the enrollment threshold, followed by a blink detected from the eye aspect ratio.
- A static photo is rejected; a blink must be observed before the vault key is released.
- Face Unlock is a convenience path; the password and Touch ID remain available at all times.
- Advanced spoofing (coordinated video replay, 3D mask, deepfake) is **not** resisted by the blink check; the master password remains the strongest path.

## Flow control

### Vault lifecycle

```mermaid
stateDiagram-v2
    [*] --> Uninitialized
    Uninitialized --> Onboarding: first launch
    Onboarding --> Locked: vault created
    Locked --> Unlocked: password / Touch ID / Face Unlock
    Unlocked --> Locked: manual lock
    Unlocked --> Locked: auto-lock timeout
    Unlocked --> Locked: window closed / app quit
    Locked --> Unlocked: successful auth
    Locked --> [*]: quit
```

### Import flow (move-to-vault)

```mermaid
flowchart LR
    A[Select source file] --> B[Read bytes]
    B --> C[Encrypt with AES-256-GCM]
    C --> D[Write opaque object]
    D --> E[Commit encrypted metadata]
    E --> F[Overwrite and delete source]
    F --> G[Refresh vault view]
```

### Export flow

```mermaid
flowchart LR
    A[Select vault item] --> B[Decrypt to temporary file]
    B --> C[Save panel]
    C --> D[Copy to destination]
    D --> E[Delete temporary plaintext]
```

### Backup and restore

```mermaid
flowchart LR
    A[Vault manifest + objects] --> B[Exclude hidden apps and temp files]
    B --> C[Copy encrypted vault state]
    C --> D[Write .macvault backup folder]
    D --> E[Restore: verify + decrypt + merge]
```

### Deletion protection

```mermaid
flowchart TD
    A[Optional guardian enabled] --> B[Installs protected copy + LaunchAgent]
    B --> C{App or project removed?}
    C -- No --> D[Continue watching]
    C -- Yes --> E[Open deletion challenge]
    E --> F[Verify identity / phrase]
    F --> G[Write self-contained encrypted backup to Downloads]
    G --> H[Allow deletion]
```

## Encryption & key hierarchy

```mermaid
flowchart TD
    P[Master password] --> KDF[PBKDF2-SHA256<br/>310,000 iterations]
    S[Random salt<br/>salt.bin] --> KDF
    KDF --> MK[Master key<br/>256-bit]
    MK --> GCM[AES-256-GCM<br/>12-byte random nonce]
    GCM --> OBJ[Encrypted file payloads]
    GCM --> META[Encrypted metadata]
    MK --> KC[Keychain convenience copy]
    KC --> TID[Touch ID gate]
    KC --> FACE[Face gate]
    FT[5 encrypted face templates] --> TK[Template key<br/>Keychain]
    TK --> FACE
```

| Property | Value |
|---|---|
| Cipher | AES-256-GCM (authenticated encryption) |
| Key size | 256 bits |
| Nonce | 12 random bytes per encryption operation |
| Key derivation | PBKDF2-SHA256, 310,000 iterations |
| Salt | Random, stored in `salt.bin` (not secret) |
| Password verification | Encrypted key-check payload (`keycheck.bin`) |
| Key lifetime | Memory only while unlocked; cleared on lock/quit |
| Biometric key storage | Keychain, `WhenUnlockedThisDeviceOnly` |
| Face templates | AES-256-GCM encrypted; photos never stored |

> **No recovery backdoor.** If the master password is lost, the encrypted data cannot be recovered. This is a design decision, not an oversight.

## Storage layout

```text
~/Library/Application Support/MacVault/
├── vault.json          # Vault manifest / KDF parameters (cipher configuration)
├── salt.bin            # Random PBKDF2 salt (not secret)
├── keycheck.bin        # Encrypted password-verification payload
├── metadata.db         # SQLite metadata (encrypted names/paths)
├── faceauth.bin        # AES-256-GCM encrypted face templates
├── objects/            # Encrypted file payloads (opaque UUID names)
├── HiddenApps/         # Moved .app bundles + encrypted manifest
│   └── manifest.bin
└── tmp/                # Temporary decrypted previews, cleared on lock/quit
```

The support directory is intentionally not surfaced in Finder. Vault contents are never stored under their original filenames.

## Security model

### Controls

| Control | Implementation |
|---|---|
| **Encryption at rest** | AES-256-GCM for payloads, metadata, and face templates |
| **Key derivation** | PBKDF2-SHA256 with 310,000 iterations and a random salt |
| **Password verification** | Encrypted key-check payload — no plaintext password comparison |
| **Key isolation** | Keys live in memory only while unlocked; cleared on lock/quit |
| **Biometric isolation** | Device-bound Keychain items; Touch ID policy evaluation |
| **Face privacy** | Only embeddings are stored; camera frames stay in memory |
| **Metadata privacy** | Encrypted filenames and folder structure; opaque payload IDs |
| **Hidden apps** | Removed from Finder/Launchpad/Spotlight; launch gated by auth |
| **Backups** | Vault backups (ciphertext copies); hidden apps and temporary files excluded |
| **Deletion protection** | Guardian + challenge + self-contained backup before destructive action |
| **Auto-lock** | Configurable idle timeout; close = lock + quit |
| **Network** | No networking, no analytics, no telemetry |

### Authentication hardening limits

- **Password lockout:** five failed attempts trigger a five-minute backoff; after the backoff the user may retry.
- **Auto-lock:** idle timeout is configurable as 1, 5, 15, or 30 minutes, or set to never.

### What SNSX Vault protects against

- Offline theft of the disk or a copied vault directory.
- Casual Finder, Spotlight, or Launchpad discovery of vault contents.
- Unauthorized access after the app has been locked.
- Accidental plaintext leakage through vault filenames or metadata.
- Static-photo face spoofing (three-frame match streak + blink liveness).
- Accidental deletion without a recovery path (optional deletion protection).

### What SNSX Vault does **not** protect against

- Malware or an attacker with control of the Mac **while the vault is unlocked**.
- Screen recording, shoulder surfing, or a compromised display pipeline.
- A forgotten master password (there is no recovery key).
- Advanced face spoofing — coordinated video replay, 3D masks, deepfakes — since the blink check only resists static images; use the master password or Touch ID for sensitive access.
- A rooted kernel, debugger attached to the process, or a compromised OS.
- Hidden app bundles at rest: macOS must execute them, so their contents remain unencrypted; the feature hides them from casual discovery and gates launching.

## Threat model

| Scenario | Result |
|---|---|
| Stolen laptop, vault locked | Ciphertext only; password or biometric required |
| Finder / Spotlight browsing | Vault contents not exposed; hidden apps removed from view |
| Attacker copies the support folder | Encrypted payloads and metadata; no plaintext |
| Attacker knows the filename | Payload names are opaque identifiers, not filenames |
| Lost master password | Data is unrecoverable by design |
| Malware while unlocked | Not fully mitigated; the key is in memory |
| Printed photo held to camera | Rejected by blink + 3-frame liveness check |
| Advanced photo/video spoofing | Not resisted; password / Touch ID preferred |
| Malicious app bundle hidden in vault | Bundle is hidden but not encrypted at rest; launch is gated |
| Root / kernel attacker | Out of scope |

## Workflows

### Daily use

1. Launch SNSX Vault.
2. Unlock with the master password, Touch ID, or Face Unlock.
3. Import files or folders; the originals are removed after encryption.
4. Organize with projects, favorites, and tags.
5. Lock manually or let auto-lock clear the key.

### Hidden applications

1. Open **Hidden Apps** in the sidebar.
2. Choose **Hide App…** and select a `.app`.
3. The bundle moves into the vault and disappears from Finder, Launchpad, and Spotlight.
4. Launch it from the Hidden Apps list; every launch re-locks the vault first.
5. Restore it to a folder or move it to the Trash when no longer needed.

### Backups

1. Open **Settings → Storage**.
2. Choose **Create Encrypted Backup…**.
3. Store the `.macvault` backup folder somewhere safe.
4. Restore with **Restore from Backup…**; hidden apps and temporary files are excluded.

## Privacy

- **No account.** There is nothing to sign up for.
- **No cloud.** The vault never leaves the Mac unless the user explicitly exports a backup.
- **No analytics.** No telemetry, crash-reporting SDKs, or ad frameworks.
- **No network calls.** Face recognition and cryptography are entirely on-device.
- **No photo retention.** Face enrollment stores embeddings, not images.

## Compatibility

| Requirement | Value |
|---|---|
| macOS | 14.0 Sonoma or later |
| Architecture | Apple Silicon (arm64) |
| Camera | Required only for Face Unlock |
| Touch ID | Required only for the Touch ID convenience path |
| Disk | Any local volume with space for the encrypted vault |

## Download

**Latest release:** [SNSX Vault v1.0.0](https://github.com/sahusatya2008/SNSX-Vault/releases/tag/v1.0.0)

1. Download `SNSX-Vault-macOS.zip` from the release.
2. Unzip and move `SNSX Vault.app` to `/Applications`.
3. Because the distribution build is ad-hoc signed, macOS may ask for confirmation:
   **Right-click → Open**, then confirm.
4. Launch the app and complete onboarding.

> **Integrity:** compare the SHA-256 of the downloaded zip with the value below.
>
> ```text
> SHA-256  721a59c58d072f31b45af70a4d645d48ea92c6b07bdffc2c8b4e7b539c8938b8
> ```

## Source protection

The public repository contains a **protected source snapshot** for reference only. It is intentionally unreadable and is **not** a buildable engineering tree; the snapshot is a reduced, protected excerpt rather than the complete production source.

- Identifiers and string literals are transformed.
- The production source, signing identity, and release pipeline remain private.
- No build instructions or dependency manifests are distributed.
- Removing or altering protection notices is prohibited.

This is deliberate: the repository exists to distribute the product and its documentation, not to enable derivative works.

## Release notes

### v1.0.0 — initial public distribution

- Native SwiftUI macOS app for encrypted local file management.
- AES-256-GCM encryption with PBKDF2-SHA256 key derivation (310,000 iterations).
- Master password, Touch ID, and on-device Face Unlock (128-d SFace embeddings, blink liveness, three-frame match streak).
- Encrypted metadata and opaque payload identifiers.
- Private file manager with projects, favorites, tags, trash, and storage views.
- Hidden Apps with launch gating.
- Auto-lock, encrypted vault backups (`.macvault`), and optional deletion protection.
- Protected distribution build with ownership labels.

## Restrictions & legal

**Proprietary software. All rights reserved.**

Copyright © 2026 **Satya Narayan Sahu**.

You are permitted to download and run the **unmodified** application for personal, non-commercial evaluation. **All other rights are reserved.**

You may **not**:

- edit, modify, patch, or create derivative works from the application or source snapshot;
- copy, redistribute, sublicense, sell, rent, or commercially exploit the application;
- reverse engineer, decompile, disassemble, or attempt to extract the source;
- remove, obscure, or alter any watermark, ownership label, copyright, or notice;
- use the project, screenshots, diagrams, or documentation in another product or repository;
- use the application for commercial purposes without prior written permission.

**Security label / watermark:** the distribution build is labeled **“Controlled by Satya Narayan Sahu”** in its bundle metadata and distribution notice.

Violations may result in legal action. See [LICENSE](LICENSE) for the full notice, [NOTICE.md](NOTICE.md) for the ownership label, and [SECURITY.md](SECURITY.md) for vulnerability reporting.

## Ownership

**Author:** Satya Narayan Sahu  
**GitHub:** [@sahusatya2008](https://github.com/sahusatya2008)  
**Copyright:** © 2026 Satya Narayan Sahu. All rights reserved.  
**Label:** Controlled by Satya Narayan Sahu

---

<div align="center">

**SNSX Vault** · Encrypted, local-first, and built for macOS.

<sub>Proprietary and restricted. No license is granted beyond personal evaluation of the unmodified build.</sub>

</div>
