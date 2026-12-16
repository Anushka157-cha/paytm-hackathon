# NEXORA — Flutter + Serverpod 4.2 + PostgreSQL

Genuine Serverpod 4.2 backend with Flutter client.

**Previous web wallet (Vite/React/PGLite) preserved at:** `../nexora_web_backup`

## Honest status of this environment

The cloud sandbox used to prepare this repo has **~1.2 GB RAM**. That is **not enough** to:

- Finish `serverpod generate` reliably
- Install full Flutter
- Run PostgreSQL + Serverpod + Flutter together

**Generated protocol stubs were removed on purpose.** They were incomplete and would not run. You must run `serverpod generate` on your laptop. Until then the client package will not compile — that is expected.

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

## Serverpod Cloud (after local MVP works)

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
serverpod cloud login
serverpod cloud deploy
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
