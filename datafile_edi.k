namespace datafile_edi;

import std;
import .internal.datafile_edi_core;

struct EdiEnvelope {
    ok:               bool = false,
    rc:               i64  = 0,
    segment_count:    i64  = 0,
    last_good_offset: i64  = 0,
}

inline fn edi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_isa_envelope_start"; }
    if rc == 2 { return "unterminated_edi_segment"; }
    return "missing_iea_envelope_trailer";
}

inline fn read_segments(doc: const u8[:]) -> EdiEnvelope {
    if !datafile_edi_core::starts_at(doc, 0, "ISA*") {
        return EdiEnvelope { ok: false, rc: 1, last_good_offset: 0, .. };
    }
    var pos:       i64 = 0;
    var segs:      i64 = 0;
    var last_good: i64 = 0;
    var has_iea = false;
    while pos < doc.len {
        if datafile_edi_core::starts_at(doc, pos, "IEA*") { has_iea = true; }
        var end_p = pos;
        while end_p >= 0 && end_p < doc.len && doc[end_p] != 126 { end_p += 1; } // '~'
        if end_p >= doc.len {
            return EdiEnvelope { ok: false, rc: 2, segment_count: segs, last_good_offset: last_good };
        }
        segs += 1;
        pos = end_p + 1;
        last_good = pos;
    }
    if !has_iea {
        return EdiEnvelope { ok: false, rc: 3, segment_count: segs, last_good_offset: last_good };
    }
    return EdiEnvelope { ok: true, rc: 0, segment_count: segs, last_good_offset: last_good };
}
