#include "../src/utils/utilhook.hpp"
#include <cassert>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iterator>
#include <cstdio>
#include <vector>
struct Case {const char *name,*pattern;std::size_t offset,operand,width;std::uint32_t expected;};
static const Case cases[]={
#include "signature_cases.inc"
};
int main(int argc,char **argv)
{
 if(argc!=2){std::puts("Usage: signature-dump-tests ac_client_dump.exe");return 2;}
 std::ifstream file(argv[1],std::ios::binary);
 std::vector<std::uint8_t> bytes((std::istreambuf_iterator<char>(file)),{});
 // This fixture test targets the exact uploaded dump; no game code executes.
 assert(bytes.size()>=0x123c00);
 const auto *text=bytes.data()+0x400;const std::size_t size=0x123800;
 for(const auto &c:cases){
  auto result=utils::find_pattern(text,size,c.pattern);
  assert(result.valid&&result.matches==1&&result.first_offset==c.offset);
  if(c.width){std::uint32_t value=0;std::memcpy(&value,text+c.offset+c.operand,c.width);assert(value==c.expected);}
 }
 std::printf("PASS: %zu actual C++ signature scans and operand checks against dump.\n",sizeof(cases)/sizeof(cases[0]));
}
