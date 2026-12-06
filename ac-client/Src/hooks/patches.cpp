#define WIN32_LEAN_AND_MEAN
#include "patches.hpp"
#include "../../Src/Game/game.hpp"
#include "../client.hpp"
#include "../utils/utilhook.hpp"
#include <cstdint>
#include <cstring>
namespace patches
{
static LONG force_switch = -1, force_busy = -1, force_recoil;
static bool table_dirty;
static const auto &off = game::offsets;
struct Hook
{
    std::uintptr_t weapon{}, original{}, saved_switch{}, saved_busy{}, saved_recoil{};
    std::uintptr_t table[game::virtual_count + 1]{};
};
static Hook hooks[game::gun_count];
using BoolFn = unsigned char(__attribute__((thiscall)) *)(void *);
using FloatFn = float(__attribute__((thiscall)) *)(void *);
static bool read_ptr(std::uintptr_t address, std::uintptr_t *value)
{
    return utils::read_pointer(address, *value);
}
static Hook *find_hook(void *weapon)
{
    unsigned i;
    uintptr_t table = 0;
    if (!read_ptr((uintptr_t)weapon, &table))
        return NULL;
    for (i = 0; i < game::gun_count; ++i)
        if (hooks[i].weapon == (uintptr_t)weapon && table == (uintptr_t)&hooks[i].table[1])
            return &hooks[i];
    return NULL;
}
static unsigned char __attribute__((thiscall)) switch_callback(void *weapon)
{
    Hook *h = find_hook(weapon);
    LONG v = InterlockedCompareExchange(&force_switch, 0, 0);
    return v >= 0 ? (unsigned char)v : (h ? ((BoolFn)h->saved_switch)(weapon) : 0);
}
static unsigned char __attribute__((thiscall)) busy_callback(void *weapon)
{
    Hook *h = find_hook(weapon);
    LONG v = InterlockedCompareExchange(&force_busy, 0, 0);
    return v >= 0 ? (unsigned char)v : (h ? ((BoolFn)h->saved_busy)(weapon) : 0);
}
static float __attribute__((thiscall)) recoil_callback(void *weapon)
{
    Hook *h = find_hook(weapon);
    return InterlockedCompareExchange(&force_recoil, 0, 0) ? 0.0f : (h ? ((FloatFn)h->saved_recoil)(weapon) : 0.0f);
}
void restore_hooks(void)
{
    unsigned i;
    for (i = 0; i < game::gun_count; ++i)
    {
        Hook *h = &hooks[i];
        uintptr_t current;
        if (h->weapon && read_ptr(h->weapon, &current) && current == (uintptr_t)&h->table[1])
        {
            if (!utils::hook(h->weapon, h->original))
                continue;
        }
        /* Keep saved callback addresses for a call already in progress. */
    }
}
void update_hook(uintptr_t weapon, int type, const Settings *s)
{
    Hook *h = &hooks[type];
    uintptr_t vtable, owner, clone;
    int needed = s->can_switch >= 0 || s->busy >= 0 || s->no_recoil;
    if (!needed)
    {
        restore_hooks();
        return;
    }
    if (!read_ptr(weapon, &vtable) || !read_ptr(weapon + off.owner, &owner))
        return;
    if (vtable != (uintptr_t)&h->table[1])
    {
        if (h->weapon && h->weapon != weapon)
        {
            uintptr_t old;
            if (read_ptr(h->weapon, &old) && old == (uintptr_t)&h->table[1])
                utils::hook(h->weapon, h->original);
        }
        if (!utils::read_memory(vtable - sizeof(uintptr_t), h->table, sizeof(h->table)) ||
            h->table[off.switch_slot + 1] != game::addresses.deselectable)
            return;
        h->weapon = weapon;
        h->original = vtable;
        h->saved_switch = h->table[off.switch_slot + 1];
        h->saved_busy = h->table[off.busy_slot + 1];
        h->saved_recoil = h->table[off.recoil_slot + 1];
        h->table[off.switch_slot + 1] = (uintptr_t)&switch_callback;
        h->table[off.busy_slot + 1] = (uintptr_t)&busy_callback;
        h->table[off.recoil_slot + 1] = (uintptr_t)&recoil_callback;
        clone = (uintptr_t)&h->table[1];
        if (!utils::hook(weapon, clone))
            return;
        client_log("Address 0x%08lX weapon %d: installed local virtual-function overrides", (unsigned long)weapon,
                   type);
    }
}
static void short_value(unsigned char *data, unsigned offset, int value)
{
    short n = (short)value;
    memcpy(data + offset, &n, sizeof(n));
}
static void weapon_tables(const Settings *s)
{
    unsigned i;
    int wants = s->enabled && (s->damage >= 0 || s->recoil >= 0 || s->spread >= 0 || s->attack_delay >= 0 ||
                               s->reload_time >= 0 || s->automatic >= 0 || s->no_recoil);
    if (!game::addresses.guns || (!wants && !table_dirty))
        return;
    for (i = 0; i < game::gun_count; ++i)
    {
        unsigned char desired[game::gun_size], current[game::gun_size];
        uintptr_t address = game::addresses.guns + i * game::gun_size;
        memcpy(desired, game::original_guns[i], sizeof(desired));
        if (s->enabled)
        {
            if (s->damage >= 0)
                short_value(desired, off.damage, s->damage);
            if (s->recoil >= 0)
                short_value(desired, off.recoil, s->recoil);
            if (s->spread >= 0)
                short_value(desired, off.spread, s->spread);
            if (s->attack_delay >= 0)
                short_value(desired, off.attack_delay, s->attack_delay);
            if (s->reload_time >= 0)
                short_value(desired, off.reload_time, s->reload_time);
            if (s->automatic >= 0)
                desired[off.automatic] = (unsigned char)s->automatic;
            if (s->no_recoil)
            {
                short_value(desired, off.recoil, 0);
                short_value(desired, off.model_rotation, 0);
                short_value(desired, off.model_kickback, 0);
                short_value(desired, off.recoil_increase, 1);
                short_value(desired, off.recoil_base, 0);
                short_value(desired, off.max_recoil, 0);
            }
        }
        if (!utils::read_memory(address, current, sizeof(current)))
            continue;
        for (unsigned offset = off.reload_time; offset < off.automatic; offset += sizeof(std::int16_t))
        {
            std::int16_t wanted{}, existing{};
            std::memcpy(&wanted, desired + offset, sizeof(wanted));
            std::memcpy(&existing, current + offset, sizeof(existing));
            if (wanted != existing && !utils::hook<std::int16_t>(address + offset, wanted))
                client_log("Weapon short write failed at 0x%08lX", static_cast<unsigned long>(address + offset));
        }
        if (desired[off.automatic] != current[off.automatic] &&
            !utils::hook<bool>(address + off.automatic, desired[off.automatic] != 0))
            client_log("Weapon boolean write failed at 0x%08lX", static_cast<unsigned long>(address + off.automatic));
    }
    table_dirty = wants;
}
void write_count(const char *name, uintptr_t address, int value, int announce)
{
    int old;
    if (value < 0 || !utils::read_memory(address, &old, sizeof(old)))
        return;
    if (old == value)
    {
        if (announce)
            client_log("Address 0x%08lX %s already %d", (unsigned long)address, name, value);
        return;
    }
    if (utils::hook(address, value))
    {
        if (announce)
            client_log("Address 0x%08lX %s %d -> %d", (unsigned long)address, name, old, value);
    }
    else if (announce)
        client_log("Address 0x%08lX %s write failed", (unsigned long)address, name);
}
void configure(const Settings *s, bool changed)
{
    InterlockedExchange(&force_switch, s->enabled ? s->can_switch : -1);
    InterlockedExchange(&force_busy, s->enabled ? s->busy : -1);
    InterlockedExchange(&force_recoil, s->enabled && s->no_recoil);
    if (changed)
    {
        weapon_tables(s);
        if (!s->enabled || (s->can_switch < 0 && s->busy < 0 && !s->no_recoil))
            restore_hooks();
        client_log("Settings %s", s->enabled ? "applied" : "disabled; weapon tables and virtual functions restored");
    }
}
} // namespace patches
