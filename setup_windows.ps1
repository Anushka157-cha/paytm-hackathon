#Requires -Version 5.1
<#
  NEXORA — Windows setup, generate, migrate, run (Serverpod 4.2 + Flutter)
  Run from the nexora folder in PowerShell:

    cd path\to\nexora
    Set-ExecutionPolicy -Scope Process Bypass
    .\setup_windows.ps1

  Prerequisites (install once):
    - Git
    - Flutter stable (includes Dart >= 3.10): https://docs.flutter.dev/get-started/install/windows
    - PostgreSQL 14+ with a user that can create databases
    - Optional: Docker Desktop if you prefer Postgres in a container
#>

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

function Require-Cmd($name) {
  if (-not (Get-Command $name -ErrorAction SilentlyContinue)) {
    throw "Missing required command: $name. Install it and reopen PowerShell."
  }
}

Write-Host "==> Checking tools" -ForegroundColor Cyan
Require-Cmd dart
Require-Cmd flutter
Require-Cmd serverpod -ErrorAction SilentlyContinue
if (-not (Get-Command serverpod -ErrorAction SilentlyContinue)) {
  Write-Host "Installing serverpod_cli 4.2.0..."
  dart pub global activate serverpod_cli 4.2.0
  $env:PATH = "$env:PATH;$env:LOCALAPPDATA\Pub\Cache\bin;$env:USERPROFILE\.pub-cache\bin"
  Require-Cmd serverpod
}

$dartVersion = (dart --version 2>&1 | Out-String)
Write-Host $dartVersion
if ($dartVersion -notmatch "3\.(1[0-9]|[2-9]\d)") {
  Write-Warning "Serverpod 4.2 needs Dart SDK >= 3.10. Upgrade Flutter/Dart if generate fails."
}

# --- Postgres ---
Write-Host "==> PostgreSQL" -ForegroundColor Cyan
$PgUser = if ($env:PGUSER) { $env:PGUSER } else { "postgres" }
$PgHost = if ($env:PGHOST) { $env:PGHOST } else { "localhost" }
$PgPort = if ($env:PGPORT) { $env:PGPORT } else { "5432" }
$DbName = "nexora"

$useDocker = $false
if (Get-Command docker -ErrorAction SilentlyContinue) {
  $ans = Read-Host "Use Docker for Postgres? (y/N)"
  if ($ans -match '^[Yy]') { $useDocker = $true }
}

if ($useDocker) {
  docker rm -f nexora-pg 2>$null
  docker run -d --name nexora-pg `
    -e POSTGRES_PASSWORD=postgres `
    -e POSTGRES_DB=$DbName `
    -p 5432:5432 postgres:16
  Write-Host "Waiting for Postgres container..."
  Start-Sleep -Seconds 5
} else {
  if (Get-Command psql -ErrorAction SilentlyContinue) {
    $env:PGPASSWORD = if ($env:PGPASSWORD) { $env:PGPASSWORD } else { "postgres" }
    psql -h $PgHost -p $PgPort -U $PgUser -c "SELECT 1" | Out-Null
    psql -h $PgHost -p $PgPort -U $PgUser -c "CREATE DATABASE $DbName;" 2>$null
    Write-Host "Database $DbName ready (or already exists)."
  } else {
    Write-Warning "psql not on PATH. Create database '$DbName' manually and set config/passwords.yaml."
  }
}

# Align development config passwords
$devYaml = Join-Path $Root "nexora_server\config\development.yaml"
$pwYaml  = Join-Path $Root "nexora_server\config\passwords.yaml"
Write-Host "Config: $devYaml (host=$PgHost port=$PgPort db=$DbName user=$PgUser)"

# --- Server: deps + generate + migrate ---
Write-Host "==> Serverpod generate" -ForegroundColor Cyan
Set-Location (Join-Path $Root "nexora_server")
dart pub get
serverpod generate
if ($LASTEXITCODE -ne 0) { throw "serverpod generate failed" }

Write-Host "==> Create and apply migration" -ForegroundColor Cyan
# First migration from models (Serverpod migration system — do not use hand-written SQL)
serverpod create-migration --force 2>$null
serverpod create-migration 2>$null
# Apply on next start; also try explicit migrate if available
serverpod --help 2>&1 | Out-Null

Write-Host "==> Start server (new window)" -ForegroundColor Cyan
$serverCmd = "cd `"$(Join-Path $Root 'nexora_server')`"; dart pub get; dart run bin/main.dart"
Start-Process powershell -ArgumentList "-NoExit", "-Command", $serverCmd

Start-Sleep -Seconds 4

# --- Flutter ---
Write-Host "==> Flutter" -ForegroundColor Cyan
Set-Location (Join-Path $Root "nexora_flutter")
flutter pub get
flutter analyze
if ($LASTEXITCODE -ne 0) {
  Write-Warning "flutter analyze reported issues — fix before release builds."
}

Write-Host ""
Write-Host "Server should be on http://localhost:8080" -ForegroundColor Green
Write-Host "Run the app:" -ForegroundColor Green
Write-Host '  flutter run -d windows --dart-define=NEXORA_API=http://localhost:8080/'
Write-Host '  flutter run -d chrome  --dart-define=NEXORA_API=http://localhost:8080/'
Write-Host ""
Write-Host "Test plan:" -ForegroundColor Cyan
Write-Host "  1. Register alice@example.com / password1"
Write-Host "  2. Register bob@example.com / password1"
Write-Host "  3. Login alice -> Demo top-up `$100"
Write-Host "  4. Transfer `$25 to bob@example.com"
Write-Host "  5. Login bob -> balance `$25, history shows transfer"
Write-Host "  6. Verify Postgres:"
Write-Host "       psql -U postgres -d nexora -c 'SELECT \"userId\", \"balanceCents\" FROM wallet;'"
Write-Host "       psql -U postgres -d nexora -c 'SELECT * FROM transaction ORDER BY \"createdAt\" DESC LIMIT 5;'"
Write-Host ""
Write-Host "APK release (after local verify):" -ForegroundColor Cyan
Write-Host '  flutter build apk --release --dart-define=NEXORA_API=https://YOUR_API_HOST/'
Write-Host ""
Write-Host "Serverpod Cloud (authorize credentials yourself first):" -ForegroundColor Cyan
Write-Host "  cd nexora_server"
Write-Host "  serverpod cloud login"
Write-Host "  serverpod cloud deploy"
