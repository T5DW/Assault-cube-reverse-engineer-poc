#pragma once
#include <cstdint>
#include "../config/settings.hpp"
namespace patches
{
void configure(const Settings *settings, bool changed);
void update_hook(std::uintptr_t weapon, int type, const Settings *settings);
void write_count(const char *name, std::uintptr_t address, int value, int announce);
void restore_hooks();
}
