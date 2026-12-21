namespace datafile_edi_core;

import std;

inline fn starts_at(s: const u8[:], off: i64, tok: const u8[:]) -> bool {
    if off + tok.len > s.len { return false; }
    for i in 0..tok.len {
        let k = off + i; if k < 0 || k >= s.len || s[k] != tok[i] { return false; }
    }
    return true;
}
