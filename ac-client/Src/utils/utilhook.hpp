#pragma once
#include <cstddef>
#include <cstdint>
#include <type_traits>

namespace utils
{
// Returns false on unreadable / non-writable memory. No exceptions are raised.
bool read_memory(std::uintptr_t address, void *destination, std::size_t size);
bool write_memory(std::uintptr_t address, const void *source, std::size_t size);

template <typename T> bool read(std::uintptr_t address, T &value)
{
    static_assert(std::is_trivially_copyable_v<T>, "read requires a trivially copyable type");
    return read_memory(address, &value, sizeof(T));
}

// utils::hook(address, 12) writes a 32-bit int. Use hook<short> or hook<bool>
// when the target field is narrower. This is a data write, not a detour.
template <typename T> bool hook(std::uintptr_t address, const T &value)
{
    static_assert(std::is_trivially_copyable_v<T>, "hook requires a trivially copyable type");
    static_assert(!std::is_array_v<T>, "Use write_memory for byte arrays");
    return write_memory(address, &value, sizeof(T));
}
bool read_pointer(std::uintptr_t address, std::uintptr_t &value);

struct PatternResult
{
    std::size_t first_offset = 0;
    std::size_t matches = 0;
    bool valid = false;
};
// Supports hex bytes and ? / ?? wildcards. Invalid patterns never match.
PatternResult find_pattern(const std::uint8_t *bytes, std::size_t size, const char *pattern);
} // namespace utils
