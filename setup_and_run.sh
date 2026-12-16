#!/usr/bin/env bash
# NEXORA local MVP bootstrap
# Run on a machine with Dart >=3.10, Flutter, PostgreSQL, and ~4GB+ RAM.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
export PATH="$PATH:$HOME/.pub-cache/bin"

echo "==> Checking tools"
command -v dart >/dev/null
command -v serverpod >/dev/null || dart pub global activate serverpod_cli 4.2.0
command -v psql >/dev/null || echo "WARN: psql not found — ensure Postgres is running"

echo "==> Server dependencies + generate"
cd "$ROOT/nexora_server"
dart pub get
serverpod generate

echo "==> Database"
# Adjust credentials to match config/development.yaml
psql -U postgres -c "CREATE DATABASE nexora;" 2>/dev/null || true
psql -U postgres -d nexora -f migrations/0001_init.sql

echo "==> Start server (background)"
dart run bin/main.dart &
SERVER_PID=$!
sleep 3

echo "==> Flutter client"
cd "$ROOT/nexora_flutter"
flutter pub get
flutter analyze
echo "Run: flutter run --dart-define=NEXORA_API=http://localhost:8080"

echo "Server PID: $SERVER_PID"
echo "Done. Verify transfer between two registered users as described in README.md"
