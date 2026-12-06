#include "settings.hpp"
#include <ctype.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define FIELD(section, key, command, member, lo, hi, def, bool)                                                        \
    {section, key, command, offsetof(Settings, member), lo, hi, def, bool}
const Setting setting_defs[] = {FIELD("Client", "Enabled", "enabled", enabled, 0, 1, 1, 1),
                                FIELD("Player", "Ammo", "ammo", ammo, -1, 9999, 30, 0),
                                FIELD("Player", "Reserve", "reserve", reserve, -1, 9999, -1, 0),
                                FIELD("Player", "Health", "health", health, -1, 9999, -1, 0),
                                FIELD("Player", "Armour", "armour", armour, -1, 9999, -1, 0),
                                FIELD("Player", "FreezeAmmo", "freeze_ammo", freeze_ammo, 0, 1, 0, 1),
                                FIELD("Player", "FreezeHealth", "freeze_health", freeze_health, 0, 1, 0, 1),
                                FIELD("Weapon", "Damage", "damage", damage, -1, 30000, -1, 0),
                                FIELD("Weapon", "Recoil", "recoil", recoil, -1, 30000, -1, 0),
                                FIELD("Weapon", "Spread", "spread", spread, -1, 30000, -1, 0),
                                FIELD("Weapon", "AttackDelay", "attack_delay", attack_delay, -1, 30000, -1, 0),
                                FIELD("Weapon", "ReloadTime", "reload_time", reload_time, -1, 30000, -1, 0),
                                FIELD("Weapon", "Automatic", "automatic", automatic, -1, 1, -1, 1),
                                FIELD("Weapon", "NoRecoil", "no_recoil", no_recoil, 0, 1, 0, 1),
                                FIELD("Functions", "CanSwitch", "can_switch", can_switch, -1, 1, -1, 1),
                                FIELD("Functions", "Busy", "busy", busy, -1, 1, -1, 1)};
const unsigned setting_count = sizeof(setting_defs) / sizeof(setting_defs[0]);
static int eq(const char *a, const char *b)
{
    while (*a && *b)
    {
        if (tolower((unsigned char)*a++) != tolower((unsigned char)*b++))
            return 0;
    }
    return *a == *b;
}
static char *trim(char *s)
{
    char *end;
    while (isspace((unsigned char)*s))
        ++s;
    end = s + strlen(s);
    while (end > s && isspace((unsigned char)end[-1]))
        --end;
    *end = 0;
    return s;
}
void settings_defaults(Settings *s)
{
    unsigned i;
    for (i = 0; i < setting_count; ++i)
        *(int *)((char *)s + setting_defs[i].offset) = setting_defs[i].def;
}
int settings_assign(Settings *s, const char *key, const char *value, char *error, size_t cap)
{
    unsigned i;
    for (i = 0; i < setting_count; ++i)
    {
        const Setting *d = &setting_defs[i];
        long n;
        char *end;
        if (!eq(key, d->command) && !eq(key, d->key))
            continue;
        if (eq(value, "default"))
            n = -1;
        else if (d->boolean && (eq(value, "true") || eq(value, "on")))
            n = 1;
        else if (d->boolean && (eq(value, "false") || eq(value, "off")))
            n = 0;
        else
        {
            errno = 0;
            n = strtol(value, &end, 10);
            if (end == value || *end || errno)
            {
                snprintf(error, cap, "Invalid value for %s", key);
                return 0;
            }
        }
        if (n < d->minimum || n > d->maximum || (eq(key, "health") && n == 0) ||
            ((eq(key, "attack_delay") || eq(key, "AttackDelay")) && n == 0))
        {
            snprintf(error, cap, "%s requires %d..%d (health/fire delay cannot be zero)", key, d->minimum, d->maximum);
            return 0;
        }
        *(int *)((char *)s + d->offset) = (int)n;
        return 1;
    }
    snprintf(error, cap, "Unknown setting: %s", key);
    return 0;
}
int settings_read(Settings *s, const char *text, char *error, size_t cap)
{
    char line[512], section[64] = "";
    unsigned line_no = 0;
    settings_defaults(s);
    if (strlen(text) >= 3 && (unsigned char)text[0] == 0xef && (unsigned char)text[1] == 0xbb &&
        (unsigned char)text[2] == 0xbf)
        text += 3;
    while (*text)
    {
        size_t n = 0;
        char *p, *equal, *comment;
        unsigned i;
        int found = 0;
        while (*text && *text != '\n')
        {
            if (n + 1 >= sizeof(line))
            {
                snprintf(error, cap, "INI line too long");
                return 0;
            }
            line[n++] = *text++;
        }
        if (*text == '\n')
            ++text;
        line[n] = 0;
        ++line_no;
        p = trim(line);
        if (!*p || *p == ';' || *p == '#')
            continue;
        if (*p == '[')
        {
            char *end = strchr(p, ']');
            if (!end || end[1])
                goto malformed;
            *end = 0;
            if (strlen(p + 1) >= sizeof(section))
                goto malformed;
            strcpy(section, p + 1);
            continue;
        }
        equal = strchr(p, '=');
        if (!equal)
            goto malformed;
        *equal++ = 0;
        comment = strchr(equal, ';');
        if (comment)
            *comment = 0;
        equal = trim(equal);
        p = trim(p);
        for (i = 0; i < setting_count; ++i)
            if (eq(section, setting_defs[i].section) && eq(p, setting_defs[i].key))
            {
                if (!settings_assign(s, setting_defs[i].command, equal, error, cap))
                    return 0;
                found = 1;
                break;
            }
        if (!found)
        {
            snprintf(error, cap, "Unknown INI key [%s] %s", section, p);
            return 0;
        }
    }
    return 1;
malformed:
    snprintf(error, cap, "Malformed INI line %u", line_no);
    return 0;
}
int settings_format(const Settings *s, char *text, size_t cap)
{
    size_t used = 0;
    const char *last = "";
    unsigned i;
    int n;
    n = snprintf(
        text, cap,
        "; AC-CLIENT: numeric -1 / default restores original weapon settings.\r\n; Player counts apply on changes, "
        "spawn/weapon change, or apply/F6.\r\n; Freeze flags continuously enforce configured ammo/health.\r\n");
    if (n < 0 || (size_t)n >= cap)
        return 0;
    used = (size_t)n;
    for (i = 0; i < setting_count; ++i)
    {
        const Setting *d = &setting_defs[i];
        if (strcmp(last, d->section))
        {
            n = snprintf(text + used, cap - used, "\r\n[%s]\r\n", d->section);
            if (n < 0 || (size_t)n >= cap - used)
                return 0;
            used += (size_t)n;
            last = d->section;
        }
        n = snprintf(text + used, cap - used, "%s=%d\r\n", d->key, *(const int *)((const char *)s + d->offset));
        if (n < 0 || (size_t)n >= cap - used)
            return 0;
        used += (size_t)n;
    }
    return 1;
}
