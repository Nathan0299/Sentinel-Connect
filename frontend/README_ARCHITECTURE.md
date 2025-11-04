# Sentinel-Connect — Architecture Overview

## Purpose
This document explains the high-level architecture of the Sentinel-Connect MVP.

## Folder structure
lib/
├─ config/ # constants, routes
├─ models/ # Contact, BluetoothDeviceModel
├─ screens/ # UI screens (one per screen)
├─ services/ # business logic: HiveService, BluetoothService
├─ utils/ # small helpers: local_store, crypto helpers
├─ widgets/ # reusable UI widgets
main.dart


## Data flow summary
1. UI (screens) ↔ Services (HiveService, BluetoothService)
2. Services persist contacts/files using Hive (offline-first)
3. QR data is JSON Map-based: `{name,email,phone,...}` — no custom adapters required for MVP maps
4. Bluetooth flows: Discovery → Connect → Transfer (mock mode available for dev)

## Key design decisions
- **Routes centralized** in `lib/config/app_routes.dart`.
- **Constants** centralized in `lib/config/constants.dart`.
- **Map-based contact storage** (simple, resilient; avoid adapter mismatches).
- **Mock Mode** available for Bluetooth to prevent device-only blockers.

## How to add a screen
1. Add UI file to `lib/screens/`
2. Add route constant in `lib/config/constants.dart`
3. Add route mapping to `lib/config/app_routes.dart`
4. Wire any services into `lib/services/` and import them in the screen

## Diagrams
(Recommended: export simple block diagram PNG and add into /docs/ folder)
