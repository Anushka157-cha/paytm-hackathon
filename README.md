# NEXORA — Flutter + Serverpod 4.2 + PostgreSQL

NEXORA is an intelligent digital wallet built with Flutter and Serverpod.

## Live deployment

- Flutter Web: https://nexora-wallet-frontend.vercel.app/
- Serverpod API: https://nexora-wallet.api.serverpod.space/
- Backend readiness: https://nexora-wallet.api.serverpod.space/readyz
- GitHub: https://github.com/Anushka157-cha/paytm-hackathon

The backend and web frontend are deployed. The API readiness endpoint returns
HTTP 200. The Android release APK and authenticated wallet-flow tests still
require an Android SDK and authorized test accounts, respectively.

What **is** complete in source:

| Area | Path | Notes |
|------|------|--------|
| Models (`.spy.yaml`) | `nexora_server/lib/src/models/` | Wallet, Transaction, UserProfile, Credential (serverOnly), AuthResponse |
| Endpoints | `nexora_server/lib/src/endpoints/` | `AuthEndpoint`, `WalletEndpoint` with **atomic** transfers |
| Config | `nexora_server/config/` | `development.yaml`, `passwords.yaml`, `generator.yaml` |
| Flutter UI | `nexora_flutter/lib/` | Login, balance, top-up, transfer, history via generated `Client` |
| Windows setup | `setup_windows.ps1` / `setup_windows.cmd` | generate → migrate → start server → analyze |

## Layout

```
nexora/
  nexora_server/     # Endpoints, models, config — run serverpod generate here
  nexora_client/     # Filled by generate (lib/src/protocol/)
  nexora_flutter/    # Flutter app using nexora_client
  setup_windows.ps1  # One-shot Windows bootstrap
  setup_windows.cmd
  README.md
```

## Windows laptop — full local MVP

### Prerequisites

1. Flutter stable (Dart >= 3.10): https://docs.flutter.dev/get-started/install/windows
2. PostgreSQL 14+ **or** Docker Desktop
3. Git

### One command

```bat
cd path\to\nexora
setup_windows.cmd
```

Or in PowerShell:

```powershell
cd path\to\nexora
Set-ExecutionPolicy -Scope Process Bypass
.\setup_windows.ps1
```

### Manual steps (same as the script)

```powershell
# CLI
dart pub global activate serverpod_cli 4.2.0
$env:PATH += ";$env:LOCALAPPDATA\Pub\Cache\bin"

# Postgres (Docker example)
docker run -d --name nexora-pg -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=nexora -p 5432:5432 postgres:16

# Generate (required — replaces empty protocol)
cd nexora_server
dart pub get
serverpod generate
serverpod create-migration
# Start server — applies pending migrations on startup in typical setups
dart run bin/main.dart

# Flutter (other terminal)
cd ..\nexora_flutter
flutter pub get
flutter analyze
flutter run -d windows --dart-define=NEXORA_API=http://localhost:8080/
# or: flutter run -d chrome --dart-define=NEXORA_API=http://localhost:8080/
```

**Migrations:** use Serverpod’s migration system (`serverpod create-migration` / apply on start). Do **not** apply ad-hoc SQL unless generate has already created the migration set.

**Redis:** disabled in `config/development.yaml` (`redis.enabled: false`). No Redis required for the MVP.

### Config defaults (`config/development.yaml`)

| Key | Value |
|-----|--------|
| API | `localhost:8080` |
| DB host/port | `localhost:5432` |
| DB name/user/password | `nexora` / `postgres` / `postgres` |

Passwords also live in `config/passwords.yaml` (dev only — do not commit production secrets).

## Core API (after generate)

| Endpoint | Methods |
|----------|---------|
| `auth` | `register(email, password, displayName?)` → `AuthResponse` |
| | `login(email, password)` → `AuthResponse` |
| `wallet` | `createWallet()`, `demoTopUp(amountCents)`, `transfer(toEmail, amountCents, description?)` |
| | `getMyWallet()`, `getHistory(limit?)` |

Transfers run inside `session.db.transaction`: debit, credit, and ledger row commit together or not at all.

## Verify with two users + Postgres

1. Register `alice@example.com` / `password1`
2. Register `bob@example.com` / `password1`
3. Login as Alice → **Demo top-up $100**
4. Transfer **$25** to `bob@example.com`
5. Login as Bob → balance **$25**, history shows transfer
6. Confirm persistence:

```sql
SELECT "userId", "balanceCents" FROM wallet;
SELECT * FROM transaction ORDER BY "createdAt" DESC LIMIT 5;
```

## Flutter analysis and APK

```powershell
cd nexora_flutter
flutter analyze
flutter build apk --release --dart-define=NEXORA_API=https://YOUR_PRODUCTION_API/
```

Point `NEXORA_API` at the public Serverpod API URL (trailing slash as expected by the generated client).

## Production builds

Build Flutter Web against the deployed API:

```powershell
cd nexora_flutter
flutter pub get
flutter analyze --no-fatal-infos
flutter build web --release --no-tree-shake-icons --dart-define=NEXORA_API=https://nexora-wallet.api.serverpod.space/
```

The release assets are written to `nexora_flutter/build/web`. Deploy that
directory with the Vercel CLI after linking the Vercel project.

Build the Android release APK (requires the Android SDK and accepted Android
SDK licenses):

```powershell
cd nexora_flutter
flutter build apk --release --dart-define=NEXORA_API=https://nexora-wallet.api.serverpod.space/
```

The APK output path is `nexora_flutter/build/app/outputs/flutter-apk/app-release.apk`.

## Serverpod Cloud

**Do not invent or commit credentials.** Log in and deploy only after you authorize the account.

Typical production settings:

| Setting | Purpose |
|---------|---------|
| Database host, port, name, user, password | Postgres |
| `requireSsl: true` | Production DB |
| Public API host / scheme | Client `NEXORA_API` |
| `serviceSecret` in passwords | Serverpod internal |

Commands (run only with your authorization):

```powershell
cd nexora_server
serverpod cloud auth login
serverpod cloud launch
```

## Troubleshooting

| Symptom | Action |
|---------|--------|
| `Protocol` / `Endpoints` missing | `cd nexora_server && serverpod generate` |
| Client package empty | Same generate step writes `nexora_client/lib/src/protocol/` |
| Auth errors after restart | Login again |
| Migration errors | Drop empty `nexora` DB, `serverpod create-migration`, restart server |
| Dart SDK too old | Upgrade Flutter so `dart --version` >= 3.10 |

## What not to do

- Do not restore hand-written files under `lib/src/generated/`
- Do not treat the old web app as the backend
- Do not enable Redis until you configure a Redis instance
- Do not deploy with the default `postgres/postgres` password
