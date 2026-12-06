"""Generate x86 forwarding stubs. Uses only the Python standard library."""
from pathlib import Path
import re
root = Path(__file__).resolve().parent
names = [n.strip() for n in (root / 'exports.txt').read_text().splitlines() if n.strip()]
assert len(names) == len(set(names))
assert all(re.fullmatch(r'[A-Za-z_][A-Za-z_0-9]*', n) for n in names)
(root / 'exports.inc').write_text(
    '#define EXPORT_COUNT %d\nstatic const char *const export_names[EXPORT_COUNT] = {\n'
    % len(names) + ''.join('    "%s",\n' % n for n in names) + '};\n')
(root / 'opengl32.def').write_text('LIBRARY OPENGL32\nEXPORTS\n' + ''.join(
    '    %s=proxy_%s\n' % (n, n) for n in names))
asm = ['.text\n.extern _targets\n.extern _resolve_export\n']
for i, name in enumerate(names):
    asm.append(f'''
.p2align 4
.globl _proxy_{name}
_proxy_{name}:
    pushfl
    pushal
    pushl ${i}
    call _resolve_export
    addl $4, %esp
    popal
    popfl
    jmp *_targets+{i * 4}
''')
(root / 'forwarders.S').write_text(''.join(asm))
print('Generated %d named OpenGL/WGL export trampolines.' % len(names))
