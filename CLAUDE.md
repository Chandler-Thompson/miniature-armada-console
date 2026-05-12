# CLAUDE.md — miniature-armada-console

## Project Overview

This is **Repo 2** — the moddable Console project for Miniature Armada. Players can fork this repo to build custom console panels. It connects to the CC Server (in Repo 1: `miniature-armada`) via WebSocket and receives read-only state pushes.

**It never sends input back to the CC Server.** Consoles are display-only.

## Run

```bash
godot res://main.tscn
```

(`godot` resolves to `~/.local/bin/godot/Godot_v4.5-stable_linux.x86_64` via alias.)

The CC Server in `miniature-armada` must be running first. This project connects to `localhost:9001`.

## Architecture

```
CC Server (miniature-armada)
    ↓ WebSocket push on localhost:9001 (JSON, read-only)
ConsoleClient (this project)
    ↓ state_updated signal
ConsolePanel subclasses (moddable panels)
```

`ConsoleClient` receives JSON from the CC Server and emits `state_updated(data)`. Each `ConsolePanel` connects to that signal and updates its display.

## Adding a New Console Panel

1. Create a folder under `consoles/your_panel_name/`
2. Create a script extending `ConsolePanel`
3. Override `on_state_update(data: Dictionary)` — this is your only entry point
4. Add your panel node as a child of the root scene in `main.tscn`
5. The `ConsoleClient` will call `on_state_update()` automatically via the signal connection

See the four built-in panels (`ship_status/`, `fleet_overview/`, `enemy_intel/`, `battle_log/`) as examples.

## Console State Schema

The JSON schema pushed by the CC Server is the public modding API. Schema documentation lives in the `miniature-armada` repo under `cc_server/`. Any breaking change to the schema is a semver major bump.

## Coding Standards

See `CODING_STANDARDS.md`. Same rules as the main repo: `class_name` before `extends`, explicit types everywhere, no magic numbers, errors via `Global.logerr()`.
