#pragma once
#include <cstddef>
#include <cstdint>
namespace game
{
inline constexpr unsigned gun_count = 9;
inline constexpr unsigned gun_size = 0x68;
inline constexpr unsigned virtual_count = 23;
struct Addresses
{
    std::uintptr_t image_base{}, player_pointer{}, guns{}, deselectable{}, busy{}, dynrecoil{}, damage_read{};
};
struct Offsets
{
    std::uintptr_t state, health, armour, current_weapon, type, owner, definition, reserve, magazine;
    unsigned reload_time, attack_delay, damage, spread, recoil, model_rotation, model_kickback;
    unsigned recoil_increase, recoil_base, max_recoil, automatic;
    unsigned switch_slot, busy_slot, recoil_slot;
};
extern Addresses addresses;
extern const Offsets offsets;
extern unsigned char original_guns[gun_count][gun_size];
bool initialize();
bool current_player(std::uintptr_t *player, std::uintptr_t *weapon, int *type);
void log_addresses();
} // namespace game
