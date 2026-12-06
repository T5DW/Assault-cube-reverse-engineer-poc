#include "utilhook.hpp"
#include <cctype>
#include <vector>
#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#endif

namespace utils
{
bool read_memory(std::uintptr_t address, void *destination, std::size_t size)
{
#ifdef _WIN32
    SIZE_T actual = 0;
    return address >= 0x10000 && destination && size &&
           ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<void *>(address), destination, size, &actual) &&
           actual == size;
#else
    (void)address;
    (void)destination;
    (void)size;
    return false; // Native tests exercise the pure pattern matcher only.
#endif
}
bool write_memory(std::uintptr_t address, const void *source, std::size_t size)
{
#ifdef _WIN32
    MEMORY_BASIC_INFORMATION region{};
    SIZE_T actual = 0;
    if (!address || !source || !size ||
        VirtualQuery(reinterpret_cast<void *>(address), &region, sizeof(region)) != sizeof(region) ||
        region.State != MEM_COMMIT || (region.Protect & (PAGE_GUARD | PAGE_NOACCESS)) ||
        !(region.Protect & (PAGE_READWRITE | PAGE_WRITECOPY | PAGE_EXECUTE_READWRITE | PAGE_EXECUTE_WRITECOPY)))
        return false;
    auto start = reinterpret_cast<std::uintptr_t>(region.BaseAddress);
    if (address < start || address - start > region.RegionSize || size > region.RegionSize - (address - start))
        return false;
    return WriteProcessMemory(GetCurrentProcess(), reinterpret_cast<void *>(address), source, size, &actual) &&
           actual == size;
#else
    (void)address;
    (void)source;
    (void)size;
    return false;
#endif
}
bool read_pointer(std::uintptr_t address, std::uintptr_t &value)
{
    return read(address, value) && value >= 0x10000 && (value & (alignof(std::uintptr_t) - 1)) == 0;
}
static int hex_digit(char c)
{
    if (c >= '0' && c <= '9')
        return c - '0';
    if (c >= 'a' && c <= 'f')
        return c - 'a' + 10;
    if (c >= 'A' && c <= 'F')
        return c - 'A' + 10;
    return -1;
}
PatternResult find_pattern(const std::uint8_t *bytes, std::size_t size, const char *pattern)
{
    PatternResult result{};
    if (!pattern || (!bytes && size))
        return result;
    std::vector<int> tokens;
    while (*pattern)
    {
        while (std::isspace(static_cast<unsigned char>(*pattern)))
            ++pattern;
        if (!*pattern)
            break;
        if (*pattern == '?')
        {
            ++pattern;
            if (*pattern == '?')
                ++pattern;
            tokens.push_back(-1);
        }
        else
        {
            int high = hex_digit(*pattern++);
            if (high < 0 || !*pattern)
                return result;
            int low = hex_digit(*pattern++);
            if (low < 0)
                return result;
            tokens.push_back((high << 4) | low);
        }
        if (*pattern && !std::isspace(static_cast<unsigned char>(*pattern)))
            return result;
    }
    if (tokens.empty())
        return result;
    result.valid = true;
    if (tokens.size() > size)
        return result;
    for (std::size_t i = 0; i <= size - tokens.size(); ++i)
    {
        bool matches = true;
        for (std::size_t j = 0; j < tokens.size(); ++j)
            if (tokens[j] >= 0 && bytes[i + j] != tokens[j])
            {
                matches = false;
                break;
            }
        if (matches)
        {
            if (result.matches == 0)
                result.first_offset = i;
            ++result.matches;
        }
    }
    return result;
}
} // namespace utils
