#define WIN32_LEAN_AND_MEAN
#include "../src/utils/utilhook.hpp"
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <windows.h>
int main()
{
    auto *page = static_cast<unsigned char *>(VirtualAlloc(nullptr, 4096, MEM_RESERVE | MEM_COMMIT, PAGE_READWRITE));
    assert(page);
    std::memset(page, 0xAA, 4096);
    auto address = reinterpret_cast<std::uintptr_t>(page);
    assert(utils::hook(address, 12));
    int number{};
    assert(utils::read(address, number) && number == 12);
    assert(utils::hook<std::int16_t>(address + 8, 123));
    assert(page[10] == 0xAA && page[7] == 0xAA);
    assert(utils::hook<bool>(address + 16, true));
    assert(page[16] == 1 && page[17] == 0xAA);
    DWORD old{};
    assert(VirtualProtect(page, 4096, PAGE_READONLY, &old));
    assert(!utils::hook(address, 99));
    assert(!utils::hook(0, 12));
    assert(VirtualFree(page, 0, MEM_RELEASE));
    puts("PASS: int/short/bool writes, neighboring bytes, read-only page rejection.");
}
