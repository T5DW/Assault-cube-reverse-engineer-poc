# AC-CLIENT C++17 (AssaultCube x86)

32-bit OPENGL32.dll proxy with a command console, live INI settings, gameplay
address logs and source. Built for the executable in your supplied dump.

## Install and launch

1. Close AssaultCube. Back up any existing custom OPENGL32.dll.
2. Extract OPENGL32.dll and the **.ac-mod** folder beside the actual 32-bit
   game EXE (usually bin_win32/ac_client.exe).
3. Launch from the normal root assaultcube.bat. The working directory must
   be the main game folder containing packages, not bin_win32. Otherwise
   AssaultCube can report missing packages/misc/notexture.jpg.
4. A console titled AC-CLIENT opens when Windows loads the DLL. This is a
   custom command console; it does not run cmd.exe or shell commands.
5. Start a local bot match. Type `help`, `status` or `addresses` in the console.

Standard Windows DLL loading/injection is supported. DLL search rules can
bypass a game-folder proxy. Manual mapping is not supported. Do not install
this file into Windows system folders. The DLL is pinned for the process
lifetime: close the game before replacing/removing it.

## Config and logs

Paths are relative to the DLL, independent of the game's working directory:

- `.ac-mod/ac-config.ini` -- full config, created with defaults if absent.
- `.ac-mod/AC-CLIENT.log` -- same [AC-CLIENT] address/event logs as the console.

The old ac-ammo.ini is no longer read and is not included in this package.
You can remove your old ac-ammo.ini and ac-ammo.log from the game folder.

Saved INI edits are checked every 250 ms and applied on a subsequent rendered
frame. Invalid edits are logged and the last valid settings remain active.
Decimal integers, true/false, and on/off are supported for boolean settings.
For fields that support it, -1 or default disables an override.

Console setting commands save the complete INI with an atomic file replacement.
This normalizes formatting and comments. Keep a writable game folder to save
settings and logs. If saving fails, a console change still applies in memory.

## Commands

| Command | Effect |
|---|---|
| help | List commands |
| status | Show settings and live values/addresses |
| addresses | Show static and current player/weapon addresses |
| ammo 100 | Set current magazine count |
| reserve 200 | Set reserve count |
| health 250 | Set live player's health |
| armour 100 | Set armour |
| freeze_ammo true | Keep magazine at configured Ammo |
| freeze_health true | Keep health at configured Health while alive |
| damage 80 | Override damage in all nine local weapon-table entries |
| recoil 0 | Override physical recoil field |
| no_recoil true | Zero camera/model/physical recoil, including a local dynrecoil override |
| spread 0 | Override weapon spread field |
| attack_delay 100 | Set weapon delay in milliseconds |
| reload_time 500 | Set reload time in milliseconds |
| automatic true | Set automatic-fire flags; false forces semi-auto behavior |
| automatic default | Restore original automatic-fire flags |
| can_switch true | Override weapon::deselectable() return to true |
| can_switch false | Override weapon::deselectable() return to false |
| can_switch default | Restore normal deselection predicate |
| busy true / false / default | Override or restore the current local weapon's busy() predicate |
| enabled false | Disable gameplay edits; restore weapon tables and virtual functions |
| enabled true | Reenable configured settings |
| apply | Reapply configured player counts on the next frame; F6 does the same |
| reload | Reload INI immediately |
| reset | Disable all value/function overrides and freeze flags; restore weapon tables |
| stop | Same as enabled false; console and OpenGL forwarding remain active |

Numeric settings accept -1 for no override. Counts are 0..9999; Health must
be 1..9999. Weapon short fields are 0..30000; AttackDelay must be 1..30000.
CanSwitch, Busy and Automatic accept -1/default, 0/false or 1/true.

Player counts apply when config changes, a live player/weapon becomes
available, the equipped weapon changes, or apply/F6 is used. Normal firing,
reloading and damage can change them afterward. Only freeze flags enforce a
count repeatedly. Health writes do not resurrect dead players and freeze_health
is not a guaranteed invulnerability hook. Setting a player field to -1 stops
future writes; it does not restore an earlier health/ammo count.

Weapon table edits affect all nine local definitions, so bots using those
definitions can also be affected. Damage edits are for local experimentation;
a remote server can calculate authoritative damage independently.
CanSwitch only overrides deselectable(), not every weapon-selection condition.
The recoil and boolean virtual overrides are attached to local weapon objects;
original functions are retained and restored when disabled.

## Address examples (original image base 0x400000)

| Item | Address or pointer path | Type |
|---|---|---|
| Player pointer | 0x58AC00 (RVA 0x18AC00) | pointer |
| Health | player + 0xEC | int32 |
| Armour | player + 0xF0 | int32 |
| Current weapon | read pointer at player + 0x364 | pointer |
| Weapon type | weapon + 0x04 | int32, 0..8 |
| Owner | read pointer at weapon + 0x08 | pointer |
| Weapon definition | read pointer at weapon + 0x0C | pointer |
| Reserve | read pointer at weapon + 0x10, then write pointed integer | int32 |
| Magazine | read pointer at weapon + 0x14, then write pointed integer | int32 |
| Guns table | 0x56BCC0 + type * 0x68 | guninfo |
| Reload time | definition + 0x46 | int16 |
| Attack delay | definition + 0x48 | int16 |
| Damage | definition + 0x4A | int16 |
| Spread | definition + 0x52 | int16 |
| Recoil | definition + 0x54 | int16 |
| Magazine capacity | definition + 0x56 | int16, logged/documented; not a setting |
| Model kick | definition + 0x58 / 0x5A | int16 |
| Recoil increase/base/max | definition + 0x5C / 0x5E / 0x60 | int16 |
| Automatic fire | definition + 0x66 | bool byte |
| weapon::deselectable | 0x4C8830, virtual slot 13 | bool __thiscall |
| Base weapon::busy | 0x41B290, virtual slot 9 | bool __thiscall; shared false-return stub |
| Base weapon::dynrecoil | 0x4C8860, virtual slot 2 | float __thiscall |
| Damage field read | 0x4C954B | movsx edi, word ptr [eax+4Ah] |

All executable addresses are derived from the runtime EXE base, so a rebase
in IDA is unnecessary. Several code signatures, the global-pointer operand,
and all nine definition names are verified before any gameplay write. An
unsupported build leaves console/OpenGL active and disables gameplay writes.
ReadProcessMemory, page checks and WriteProcessMemory guard data access.

## Source layout

| File | Purpose |
|---|---|
| Src/Game/game.cpp | Central addresses, all member offsets, and 26 signatures with resolution/validation |
| Src/Game/game.hpp | Resolved address and layout declarations |
| src/hooks/patches.cpp | Gameplay values, recoil, boolean-return overrides and restoring originals |
| src/utils/utilhook.cpp | Checked memory operations and wildcard signature scanner |
| src/utils/utilhook.hpp | `utils::hook(address, value)` and typed read/write templates |
| src/client.cpp | Console, file watcher, logs and render-thread dispatch |
| src/config/settings.cpp | INI and command settings parser |
| src/proxy/proxy.cpp | DLL entry point and OpenGL initialization |
| src/proxy/forwarders.S | x86 OpenGL/WGL trampolines |
| tests/ | Parser, scanner, dump-signature and Windows write tests |

Everything is inside the `ac-client` folder. There are no C implementation
files: the implementation is C++17; the x86 forwarding assembly remains assembly.

## Using the hook utility

```cpp
#include "src/utils/utilhook.hpp"

// Syntax example only: replace this with a confirmed writable data address.
// Do not execute this placeholder address in your game.
utils::hook(0x12345, 12);              // writes sizeof(int): 4 bytes
utils::hook<short>(short_address, 12); // writes 2 bytes
utils::hook<bool>(flag_address, true); // writes 1 byte
```

The helper returns true when the write succeeds, false otherwise. It checks
that memory is committed and writable. It does not turn an instruction or a
string-reference address into an ammo address. It performs a data write;
function-return overrides are implemented separately by local virtual-table
copies in patches.cpp.

Example with an actual resolved ammo pointer chain:

```cpp
#include "Src/Game/game.hpp"
#include "src/utils/utilhook.hpp"

bool set_ammo(int amount)
{
    std::uintptr_t player{}, weapon{}, ammo{};
    int type{};
    if (amount < 0 || amount > 9999 ||
        !game::current_player(&player, &weapon, &type) ||
        !utils::read_pointer(weapon + game::offsets.magazine, ammo))
        return false;
    return utils::hook(ammo, amount);
}
```

Call game changes from the existing rendering/game-thread callback, as the
client already does. Numeric player writes in patches.cpp use the same utility;
weapon short and boolean fields use the explicit narrow types.

## Signatures

All 26 patterns live in Src/Game/game.cpp. `signatures.json` is a readable
catalog of the same patterns. They cover the player/gun roots, every exposed
player/weapon member and the boolean/recoil function sites. Each pattern must
match uniquely in the executable's .text section. Absolute operands are
wildcarded for ASLR; roots are extracted from instructions, and member
operands are checked against the centralized layout. Reference RVAs and gun
definition names are also checked, so these are specific to your uploaded
build, not a promise of compatibility with other game versions. A mismatch
keeps the console/OpenGL proxy running and disables gameplay writes.

Busy() is a tiny shared false-return stub, so its signature includes adjacent
context. No global false-return stub is patched. Per-weapon virtual-table
copies retain the original functions for restoration.

## Building and tests

Install Zig on PATH and run Build-Windows.cmd. A 32-bit MinGW-w64 g++ fallback
is also included. The code uses GNU-style x86 assembly and thiscall attributes;
this is not an MSVC solution. The included DLL is already compiled for x86.

Run Build-Tests-Windows.cmd to build/run parser, utility and writable-page
tests on Windows. The Windows write test exercises int/short/bool width,
neighboring bytes and read-only page rejection. It has not been run here.

Native C++17 parser and utility tests, plus all 26 signature scans against the
uploaded dump, passed here. The DLL passed a strict warnings-as-errors build.
Windows console/rendering and in-game behavior have not been tested here.
See validation.json and address_evidence.json for verification details.

DllMain schedules the console worker without waiting; console/file work runs
after attach. Gameplay writes run on glClear's calling thread. If rendering
stops, settings can still be saved but game writes wait for rendering to resume.
The DLL remains pinned until game exit; use stop to disable changes, then close
the game before replacing/removing the DLL.

OpenGL/WGL forwarding is by name; private Windows ordinal compatibility is
not promised. The real library is loaded from its absolute system path and
kept loaded. Driver extension pointers from wglGetProcAddress pass through.

Source references used to interpret the dump:
- https://github.com/assaultcube/AC/blob/master/source/src/entity.h
- https://github.com/assaultcube/AC/blob/master/source/src/weapon.h
- https://github.com/assaultcube/AC/blob/master/source/src/weapon.cpp
- https://learn.microsoft.com/en-us/windows/win32/dlls/dllmain

The export-name list comes from MinGW-w64; see MINGW-NOTICE.txt.
