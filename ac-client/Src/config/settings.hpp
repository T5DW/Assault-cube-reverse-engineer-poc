#ifndef AC_SETTINGS_H
#define AC_SETTINGS_H
#include <stddef.h>
typedef struct
{
    int enabled, ammo, reserve, health, armour, freeze_ammo, freeze_health;
    int damage, recoil, spread, attack_delay, reload_time, automatic, no_recoil;
    int can_switch, busy;
} Settings;
typedef struct
{
    const char *section, *key, *command;
    size_t offset;
    int minimum, maximum, def, boolean;
} Setting;
extern const Setting setting_defs[];
extern const unsigned setting_count;
void settings_defaults(Settings *s);
int settings_assign(Settings *s, const char *key, const char *value, char *error, size_t capacity);
int settings_read(Settings *s, const char *text, char *error, size_t capacity);
int settings_format(const Settings *s, char *text, size_t capacity);
#endif
