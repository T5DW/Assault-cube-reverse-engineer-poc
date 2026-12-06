#define WIN32_LEAN_AND_MEAN
#include "game.hpp"
#include "../../src/client.hpp"
#include "../../src/utils/utilhook.hpp"
#include <cstring>
#include <vector>
#include <windows.h>

namespace game
{
Addresses addresses{};
// All version-specific member offsets and virtual indices are defined here.
const Offsets offsets{0x76, 0xec, 0xf0, 0x364, 0x04, 0x08, 0x0c, 0x10, 0x14, 0x46, 0x48, 0x4a,
                      0x52, 0x54, 0x58, 0x5a,  0x5c, 0x5e, 0x60, 0x66, 13,   9,    2};
unsigned char original_guns[gun_count][gun_size]{};
static const auto &off = offsets;
static bool read_ptr(std::uintptr_t address, std::uintptr_t *value)
{
    return utils::read_pointer(address, *value);
}

enum class Resolve
{
    absolute,
    member,
    function
};
struct Signature
{
    const char *name;
    std::uintptr_t reference_rva;
    const char *pattern;
    Resolve resolve;
    unsigned operand_offset, operand_width;
    std::uintptr_t expected;
    std::uintptr_t Addresses::*destination;
};
// Contextual signatures verified unique in the uploaded dump's .text section.
// Absolute address operands are wildcarded for ASLR. Reference RVAs and member
// operands are also checked: these are verified-build signatures, not a claim
// of cross-version compatibility. Busy() needs adjacent context because its
// three-byte false-return stub appears in multiple places.
static const Signature signatures[] = {
    {"LocalPlayer", 0x7f8cf, "8B 1D ? ? ? ? 56 8B 08 85 C9 79 04 8B F3 EB", Resolve::absolute, 2, 4, 0x18ac00,
     &Addresses::player_pointer},
    {"GunTable", 0xc7419, "6B C6 68 89 71 04 89 51 08 C7 41 20 00 00 00 00", Resolve::absolute, 23, 4, 0x16bcc0,
     &Addresses::guns},
    {"Health", 0x7fb09, "8B 8E EC 00 00 00 E8 8C 6D 05 00 5E 5B 5F 81 C4", Resolve::member, 2, 4, offsets.health,
     nullptr},
    {"Armour", 0x7fb4e, "8B 8E F0 00 00 00 E8 47 6D 05 00 5E 5B 5F 81 C4", Resolve::member, 2, 4, offsets.armour,
     nullptr},
    {"PlayerState", 0xc884b, "80 78 76 00 75 0C 83 B8 10 03 00 00 00 75 03 B0", Resolve::member, 2, 1, offsets.state,
     nullptr},
    {"CurrentWeapon", 0x7f940, "8B 86 64 03 00 00 8B 48 14 8B 09 E8 50 6F 05 00", Resolve::member, 2, 4,
     offsets.current_weapon, nullptr},
    {"WeaponType", 0xc7111,
     "8B 41 04 8B 0D ? ? ? ? 2B 8A EC 01 00 00 8B 84 82 4C 01 00 00 3B C6 BA 14 01 00 00 0F 4C F0", Resolve::member, 2,
     1, offsets.type, nullptr},
    {"WeaponOwner", 0xc9100,
     "8B 51 08 56 8B 8A 64 03 00 00 8B 41 0C 0F BF 70 48 8B 41 04 8B 0D ? ? ? ? 2B 8A EC 01 00 00 8B 84 82 4C 01 00 00 "
     "3B C6 0F 4C F0 3B CE 5E 0F",
     Resolve::member, 2, 1, offsets.owner, nullptr},
    {"WeaponDefinition", 0xc8861, "8B 41 0C 0F BF 40 54 89 04 24 DB 04 24 59 C3 8B", Resolve::member, 2, 1,
     offsets.definition, nullptr},
    {"Magazine", 0x7f946, "8B 48 14 8B 09 E8 50 6F 05 00 5E 5B 5F 81 C4 04", Resolve::member, 2, 1, offsets.magazine,
     nullptr},
    {"Reserve", 0x7f990, "8B 48 10 8B 09 E8 06 6F 05 00 5E 5B 5F 81 C4 04", Resolve::member, 2, 1, offsets.reserve,
     nullptr},
    {"ReloadTime", 0x2598b, "0F BF 40 46 66 0F 6E C0 8B 41 18 0F 5B C0 8B 00", Resolve::member, 3, 1,
     offsets.reload_time, nullptr},
    {"AttackDelay", 0xc910d,
     "0F BF 70 48 8B 41 04 8B 0D ? ? ? ? 2B 8A EC 01 00 00 8B 84 82 4C 01 00 00 3B C6 0F 4C F0 3B", Resolve::member, 3,
     1, offsets.attack_delay, nullptr},
    {"Damage", 0xc954b, "0F BF 78 4A 33 C0 83 7E 04 03 89 44 24 58 89 44", Resolve::member, 3, 1, offsets.damage,
     nullptr},
    {"Spread", 0xc8873, "0F BF 40 52 C3 CC CC CC CC CC CC CC CC 80 3D BD", Resolve::member, 3, 1, offsets.spread,
     nullptr},
    {"Recoil", 0xc8864, "0F BF 40 54 89 04 24 DB 04 24 59 C3 8B 41 0C 0F", Resolve::member, 3, 1, offsets.recoil,
     nullptr},
    {"ModelRotation", 0x25ad6, "0F B7 48 58 66 85 C9 75 06 66 39 48 5A 74 3A 0F", Resolve::member, 3, 1,
     offsets.model_rotation, nullptr},
    {"ModelKickback", 0x25b01, "0F BF 40 5A 66 0F 6E D8 0F 5B DB F3 0F 59 5E 04", Resolve::member, 3, 1,
     offsets.model_kickback, nullptr},
    {"RecoilIncrease", 0xc8e08, "0F BF 43 5C F3 0F 2A 57 1C F3 0F 2A C0 0F BF 43", Resolve::member, 3, 1,
     offsets.recoil_increase, nullptr},
    {"RecoilBase", 0xc8e15, "0F BF 43 5E F3 0F 5E D0 0F 57 C0 F3 0F 2A C0 0F", Resolve::member, 3, 1,
     offsets.recoil_base, nullptr},
    {"MaxRecoil", 0xc8e24, "0F BF 43 60 F3 0F 59 D2 F3 0F 59 05 ? ? ? ?", Resolve::member, 3, 1, offsets.max_recoil,
     nullptr},
    {"Automatic", 0xc7311, "80 78 66 00 75 0A 8B 46 08 C6 80 04 02 00 00 00", Resolve::member, 2, 1, offsets.automatic,
     nullptr},
    {"CanSwitch", 0xc8830, "83 79 20 00 0F 94 C0 C3 CC CC CC CC CC CC CC CC", Resolve::function, 0, 0, 0,
     &Addresses::deselectable},
    {"Busy", 0x1b290, "32 C0 C3 CC CC CC CC CC CC CC CC CC CC CC CC CC 56 8B F1 8B", Resolve::function, 0, 0, 0,
     &Addresses::busy},
    {"DynRecoil", 0xc8860, "51 8B 41 0C 0F BF 40 54 89 04 24 DB 04 24 59 C3", Resolve::function, 0, 0, 0,
     &Addresses::dynrecoil},
    {"DamageRead", 0xc954b, "0F BF 78 4A 33 C0 83 7E 04 03 89 44 24 58 89 44", Resolve::function, 0, 0, 0,
     &Addresses::damage_read},
};

static bool get_text(std::vector<std::uint8_t> &text, std::uintptr_t &text_rva)
{
    IMAGE_DOS_HEADER dos{};
    IMAGE_NT_HEADERS32 nt{};
    if (!utils::read(addresses.image_base, dos) || dos.e_magic != IMAGE_DOS_SIGNATURE || dos.e_lfanew <= 0 ||
        dos.e_lfanew > 0x1000 || !utils::read(addresses.image_base + dos.e_lfanew, nt) ||
        nt.Signature != IMAGE_NT_SIGNATURE || nt.FileHeader.Machine != IMAGE_FILE_MACHINE_I386 ||
        nt.OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR32_MAGIC || nt.FileHeader.NumberOfSections == 0 ||
        nt.FileHeader.NumberOfSections > 32)
        return false;
    auto section_address = addresses.image_base + dos.e_lfanew + sizeof(DWORD) + sizeof(IMAGE_FILE_HEADER) +
                           nt.FileHeader.SizeOfOptionalHeader;
    for (unsigned i = 0; i < nt.FileHeader.NumberOfSections; ++i)
    {
        IMAGE_SECTION_HEADER section{};
        if (!utils::read(section_address + i * sizeof(section), section))
            return false;
        if (std::memcmp(section.Name, ".text", 5) != 0)
            continue;
        auto size = section.Misc.VirtualSize;
        if (!size || size > 16 * 1024 * 1024 || section.VirtualAddress > nt.OptionalHeader.SizeOfImage ||
            size > nt.OptionalHeader.SizeOfImage - section.VirtualAddress)
            return false;
        text.resize(size);
        text_rva = section.VirtualAddress;
        return utils::read_memory(addresses.image_base + text_rva, text.data(), text.size());
    }
    return false;
}

bool initialize()
{
    addresses = {};
    addresses.image_base = reinterpret_cast<std::uintptr_t>(GetModuleHandleW(nullptr));
    std::vector<std::uint8_t> text;
    std::uintptr_t text_rva = 0;
    if (!get_text(text, text_rva))
    {
        client_log("Signature scan failed: cannot read x86 .text section.");
        return false;
    }
    Addresses resolved{};
    resolved.image_base = addresses.image_base;
    bool valid = true;
    for (const auto &sig : signatures)
    {
        const auto result = utils::find_pattern(text.data(), text.size(), sig.pattern);
        if (!result.valid || result.matches != 1 || text_rva + result.first_offset != sig.reference_rva)
        {
            client_log("Signature %s rejected: %lu matches / reference mismatch", sig.name,
                       static_cast<unsigned long>(result.matches));
            valid = false;
            continue;
        }
        const auto site = addresses.image_base + text_rva + result.first_offset;
        std::uintptr_t value = site;
        if (sig.resolve != Resolve::function)
        {
            value = 0;
            if (!utils::read_memory(site + sig.operand_offset, &value, sig.operand_width) ||
                value != (sig.resolve == Resolve::absolute ? addresses.image_base + sig.expected : sig.expected))
            {
                client_log("Signature %s rejected: operand mismatch", sig.name);
                valid = false;
                continue;
            }
        }
        if (sig.destination)
            resolved.*(sig.destination) = value;
        client_log("Address 0x%08lX signature %s -> %s0x%lX", static_cast<unsigned long>(site), sig.name,
                   sig.resolve == Resolve::member ? "member + " : "", static_cast<unsigned long>(value));
    }
    if (!valid || !resolved.player_pointer || !resolved.guns)
        return false;
    if (!utils::read_memory(resolved.guns, original_guns, sizeof(original_guns)))
        return false;
    const char *names[gun_count] = {"knife",  "pistol",  "carbine", "shotgun", "subgun",
                                    "sniper", "assault", "grenade", "pistol"};
    for (unsigned i = 0; i < gun_count; ++i)
    {
        char name[24]{};
        std::memcpy(name, original_guns[i], 23);
        if (std::strcmp(name, names[i]) != 0)
        {
            client_log("Gun table layout rejected at index %u", i);
            return false;
        }
    }
    addresses = resolved;
    return true;
}
void log_addresses()
{
    client_log("Address 0x%08lX EXE image base", static_cast<unsigned long>(addresses.image_base));
    client_log("Address 0x%08lX local-player pointer", static_cast<unsigned long>(addresses.player_pointer));
    client_log("Address 0x%08lX weapon table", static_cast<unsigned long>(addresses.guns));
    client_log("Address 0x%08lX weapon::deselectable() bool", static_cast<unsigned long>(addresses.deselectable));
    client_log("Address 0x%08lX base weapon::busy() bool", static_cast<unsigned long>(addresses.busy));
    client_log("Address 0x%08lX base weapon::dynrecoil() float", static_cast<unsigned long>(addresses.dynrecoil));
}
bool current_player(uintptr_t *player, uintptr_t *weapon, int *type)
{
    uintptr_t owner, info;
    int health;
    unsigned char state;
    return read_ptr(game::addresses.player_pointer, player) && utils::read_memory(*player + off.state, &state, 1) &&
           state == 0 && utils::read_memory(*player + off.health, &health, sizeof(health)) && health > 0 &&
           health <= 100000 && read_ptr(*player + off.current_weapon, weapon) &&
           read_ptr(*weapon + off.owner, &owner) && owner == *player &&
           utils::read_memory(*weapon + off.type, type, sizeof(*type)) && *type >= 0 &&
           static_cast<unsigned>(*type) < game::gun_count && read_ptr(*weapon + off.definition, &info) &&
           info == game::addresses.guns + (unsigned)*type * game::gun_size;
}
} // namespace game
