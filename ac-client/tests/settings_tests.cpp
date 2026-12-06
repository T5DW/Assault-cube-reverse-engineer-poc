#include "../src/config/settings.hpp"
#include <assert.h>
#include <stdio.h>
#include <string.h>
int main(int argc, char **argv)
{
    Settings s, round;
    char text[4096], error[256];
    settings_defaults(&s);
    if (argc == 2 && !strcmp(argv[1], "--default"))
    {
        assert(settings_format(&s, text, sizeof(text)));
        fputs(text, stdout);
        return 0;
    }
    assert(s.enabled == 1 && s.ammo == 30 && s.health == -1 && s.automatic == -1 && s.can_switch == -1);
    assert(settings_assign(&s, "ammo", "250", error, sizeof(error)) && s.ammo == 250);
    assert(settings_assign(&s, "automatic", "true", error, sizeof(error)) && s.automatic == 1);
    assert(settings_assign(&s, "can_switch", "false", error, sizeof(error)) && s.can_switch == 0);
    assert(settings_assign(&s, "busy", "default", error, sizeof(error)) && s.busy == -1);
    assert(settings_assign(&s, "freeze_health", "on", error, sizeof(error)) && s.freeze_health == 1);
    assert(settings_assign(&s, "no_recoil", "true", error, sizeof(error)) && s.no_recoil == 1);
    assert(!settings_assign(&s, "ammo", "10000", error, sizeof(error)) && s.ammo == 250);
    assert(!settings_assign(&s, "ammo", "99999999999999999999999999", error, sizeof(error)));
    assert(!settings_assign(&s, "ammo", "30oops", error, sizeof(error)));
    assert(!settings_assign(&s, "health", "0", error, sizeof(error)));
    assert(!settings_assign(&s, "attack_delay", "0", error, sizeof(error)));
    assert(!settings_assign(&s, "enabled", "default", error, sizeof(error)));
    assert(!settings_assign(&s, "unknown", "1", error, sizeof(error)));
    assert(settings_format(&s, text, sizeof(text)));
    assert(settings_read(&round, text, error, sizeof(error)) && memcmp(&s, &round, sizeof(s)) == 0);
    assert(settings_read(
        &s, "\xef\xbb\xbf[Player]\r\nAmmo=123 ; comment\r\n[Functions]\r\nCanSwitch=true\r\nBusy=false\r\n", error,
        sizeof(error)));
    assert(s.ammo == 123 && s.can_switch == 1 && s.busy == 0);
    assert(!settings_read(&s, "[Player]\nAmmo=blah\n", error, sizeof(error)));
    assert(!settings_read(&s, "[Player]\nUnknown=1\n", error, sizeof(error)));
    assert(!settings_read(&s, "[Player\nAmmo=30\n", error, sizeof(error)));
    assert(!settings_format(&s, text, 8));
    puts("PASS: defaults, command validation, boolean overrides, INI round-trip, BOM/comments, malformed/overflow "
         "rejection.");
    return 0;
}
