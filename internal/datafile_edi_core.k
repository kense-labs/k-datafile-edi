namespace datafile_edi_core;

import std;

fn starts_at(s: const u8[:], off: i64, tok: const u8[:]) -> bool {
    if off + tok.len > s.len { return false; }
    for i in 0..tok.len {
        if s[off + i] != tok[i] { return false; }
    }
    return true;
}
