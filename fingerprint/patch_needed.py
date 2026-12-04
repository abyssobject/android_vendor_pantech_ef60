#!/usr/bin/env python3
# In-place DT_NEEDED edit of a 32-bit little-endian ELF shared library: the file layout,
# segments and every other byte stay the same.
#   patch_needed.py <file> remove:<lib> ... rename:<old>=<new> ...
# remove: drops the DT_NEEDED entry (later entries move up, DT_NULL fills the end).
# rename: rewrites the library name inside .dynstr; the new name must not be longer.
import struct, sys

DT_NULL, DT_NEEDED, DT_STRTAB, DT_STRSZ = 0, 1, 5, 10
path = sys.argv[1]
d = bytearray(open(path, "rb").read())
assert d[:4] == b"\x7fELF" and d[4] == 1 and d[5] == 1, "not ELF32 LE"
e_phoff, = struct.unpack_from("<I", d, 28)
e_phentsize, e_phnum = struct.unpack_from("<HH", d, 42)
loads, dyn = [], None
for i in range(e_phnum):
    p_type, p_offset, p_vaddr, _, p_filesz = struct.unpack_from("<IIIII", d, e_phoff + i * e_phentsize)
    if p_type == 1:
        loads.append((p_vaddr, p_offset, p_filesz))
    elif p_type == 2:
        dyn = (p_offset, p_filesz)

def v2o(v):
    for va, off, sz in loads:
        if va <= v < va + sz:
            return off + v - va
    raise ValueError(hex(v))

entries = [struct.unpack_from("<iI", d, dyn[0] + 8 * i) for i in range(dyn[1] // 8)]
strtab = v2o(next(v for t, v in entries if t == DT_STRTAB))
name = lambda off: d[strtab + off:d.index(b"\0", strtab + off)].decode()

for op in sys.argv[2:]:
    kind, arg = op.split(":", 1)
    if kind == "remove":
        idx = [i for i, (t, v) in enumerate(entries) if t == DT_NEEDED and name(v) == arg]
        assert len(idx) == 1, f"{arg}: {len(idx)} entries"
        del entries[idx[0]]
        entries.append((DT_NULL, 0))
    elif kind == "rename":
        old, new = arg.split("=")
        assert len(new) <= len(old)
        hits = [v for t, v in entries if t == DT_NEEDED and name(v) == old]
        assert len(hits) == 1, f"{old}: {len(hits)} entries"
        o = strtab + hits[0]
        d[o:o + len(old) + 1] = new.encode() + b"\0" * (len(old) - len(new) + 1)
for i, (t, v) in enumerate(entries):
    struct.pack_into("<iI", d, dyn[0] + 8 * i, t, v)
open(path, "wb").write(d)
