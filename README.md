# Assault-cube-reverse-engineer-poc

# AC-CLIENT By T5DW

A C++17 modding and reverse-engineering practice client for **32-bit AssaultCube**.

Loads through an `OPENGL32.dll` proxy and provides a command console, configurable gameplay settings, automatic config reloading, and address logging.

## Features

- Console opens when the DLL loads.
- Config changes reload automatically.
- Magazine ammo, reserve ammo, health, and armour settings.
- Weapon damage, recoil, spread, fire delay, and reload-time settings.
- Automatic-fire and boolean function overrides.
- Address and event logs prefixed with `[AC-CLIENT]`.
- 26 signatures verified against the target dump.
- Typed memory utilities using `utils::hook(address, value)`.

## Installation

1. Close AssaultCube.
2. Back up any existing custom `OPENGL32.dll`.
3. Place `OPENGL32.dll` and `.ac-mod` beside the **32-bit game executable**.
4. Launch using the normal `assaultcube.bat` from the main game folder.

Keep the game's working directory set to the folder containing `packages`.

## Configuration

Settings and logs are stored beside the DLL:

- `.ac-mod/ac-config.ini`
- `.ac-mod/AC-CLIENT.log`

Saved config changes are checked every **250 ms**. Gameplay changes apply on a subsequent rendered frame.

Example configuration:

```ini
[Client]
Enabled=1

[Player]
Ammo=100
Reserve=200
Health=100
Armour=100
FreezeAmmo=0
FreezeHealth=0

[Weapon]
Damage=-1
Recoil=-1
Spread=-1
AttackDelay=-1
ReloadTime=-1
Automatic=-1
NoRecoil=0

[Functions]
CanSwitch=-1
Busy=-1
```

Use `-1` to disable supported numeric or function overrides. Boolean settings accept `true`/`false` or `1`/`0`.

## Console Commands

| Command | Description |
|---|---|
| `help` | List available commands |
| `status` | Show settings and live values |
| `addresses` | Show resolved addresses |
| `ammo 100` | Set magazine ammo |
| `reserve 200` | Set reserve ammo |
| `health 250` | Set health while alive |
| `armour 100` | Set armour |
| `freeze_ammo true` | Continuously maintain configured ammo |
| `freeze_health true` | Maintain configured health while alive |
| `damage 80` | Override weapon damage |
| `recoil 0` | Override the recoil field |
| `no_recoil true` | Enable recoil overrides |
| `spread 0` | Override weapon spread |
| `attack_delay 100` | Set fire delay in milliseconds |
| `reload_time 500` | Set reload time in milliseconds |
| `automatic true` | Enable automatic-fire flags |
| `can_switch true` | Force the weapon deselection predicate to return true |
| `busy false` | Force the local weapon's busy predicate to return false |
| `apply` | Reapply configured player values |
| `reload` | Reload the config immediately |
| `reset` | Disable overrides and restore weapon definitions |
| `stop` | Disable gameplay changes while keeping the console active |

Press **F6** in the game to reapply configured player values.

Setting commands save their values to the INI. Ammo and health can change through normal gameplay unless their freeze settings are enabled.

## Source Layout

| Path | Purpose |
|---|---|
| `Src/Game/game.cpp` | Address definitions, member offsets, signatures, and resolution |
| `Src/Game/game.hpp` | Game declarations |
| `src/hooks/patches.cpp` | Gameplay changes and virtual-function overrides |
| `src/utils/utilhook.cpp` | Memory utilities and signature scanning |
| `src/utils/utilhook.hpp` | Typed read/write helpers |
| `src/client.cpp` | Console, config watcher, and logging |
| `src/config/settings.cpp` | Settings parsing |
| `src/proxy/proxy.cpp` | DLL entry point and OpenGL forwarding |
| `src/proxy/forwarders.S` | x86 forwarding trampolines |
| `tests/` | Config, signature, and memory utility tests |

## Hook Utilities

```cpp
#include "src/utils/utilhook.hpp"

utils::hook(ammo_address, 100);              // 4-byte integer
utils::hook<short>(damage_address, 80);       // 2-byte integer
utils::hook<bool>(automatic_address, true);  // 1-byte boolean
```

`utils::hook` returns whether the memory write succeeded. The address must point to the correct writable field.

This helper writes data. Function-return overrides are implemented separately through local virtual-table copies.

## Building

Install **Zig** and add it to `PATH`, then run:

```bat
Build-Windows.cmd
```

The build script also supports `i686-w64-mingw32-g++`.

The output is a **32-bit `OPENGL32.dll`**. The project uses C++17 and GNU-style x86 assembly.

To build and run the Windows utility tests:

```bat
Build-Tests-Windows.cmd
```

## Compatibility and Testing

The signatures target the executable used in the supplied AssaultCube dump. They are not guaranteed to work across game versions.

If signature validation fails, gameplay writes are disabled while the console and OpenGL forwarding remain active.

Validation completed:

- C++17 build with warnings treated as errors.
- Config parser and signature utility tests.
- All 26 signature scans and operand checks against the dump.
- Coverage of all 76 OpenGL functions imported by the target executable.

**Windows runtime and in-game behavior have not been tested.**

## Notes

- Intended for local reverse-engineering practice and bot matches.
- Weapon-definition edits can also affect bots using those definitions.
- Remote servers may calculate damage independently.
- Freezing health does not guarantee invulnerability or resurrect dead players.
- Close the game before replacing or removing the DLL.

## References

- [AssaultCube source](https://github.com/assaultcube/AC)
- [Zig](https://ziglang.org/)
- See `MINGW-NOTICE.txt` for the notice accompanying the OpenGL export-name list.
