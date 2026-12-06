#include "../src/utils/utilhook.hpp"
#include <cassert>
#include <cstdint>
#include <cstdio>
int main()
{
    const std::uint8_t bytes[]{0x8B, 0x41, 0x14, 0x90, 0x8B, 0x41, 0x10};
    auto one = utils::find_pattern(bytes, sizeof(bytes), "8B 41 14");
    assert(one.valid && one.matches == 1 && one.first_offset == 0);
    auto two = utils::find_pattern(bytes, sizeof(bytes), "8b 41 ?");
    assert(two.valid && two.matches == 2);
    auto second = utils::find_pattern(bytes, sizeof(bytes), "90 8B ?? 10");
    assert(second.valid && second.matches == 1 && second.first_offset == 3);
    assert(utils::find_pattern(bytes, sizeof(bytes), "CC").matches == 0);
    assert(!utils::find_pattern(bytes, sizeof(bytes), "8B Z0").valid);
    assert(!utils::find_pattern(bytes, sizeof(bytes), "8").valid);
    assert(!utils::find_pattern(bytes, sizeof(bytes), "8?").valid);
    assert(!utils::find_pattern(bytes, sizeof(bytes), "?A").valid);
    assert(!utils::find_pattern(bytes, sizeof(bytes), "").valid);
    assert(!utils::find_pattern(nullptr, 1, "8B").valid);
    assert(utils::find_pattern(bytes, 0, "8B").matches == 0);
    assert(utils::find_pattern(bytes, 1, "8B 41").matches == 0);
    // Null writes must fail safely on both supported platforms and test hosts.
    assert(!utils::hook(0, 12));
    assert(!utils::hook<bool>(0, true));
    puts("PASS: unique/wildcard/ambiguous/missing/invalid signatures and rejected null writes.");
}
