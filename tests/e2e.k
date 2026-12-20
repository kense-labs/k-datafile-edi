import std;
import datafile_edi from "..";

fn main() {
    let edi = "ISA*00~GS*PO~ST*850~SE*2~IEA*1~";
    let r = datafile_edi::read_segments(edi);
    assert(r.ok && r.segment_count == 5 && r.last_good_offset == edi.len);

    let bad = datafile_edi::read_segments("ISA*00~GS*PO~");
    assert(!bad.ok && bad.rc == 3 && bad.segment_count == 2);
    assert(datafile_edi::edi_diagnostic(bad.rc) == "missing_iea_envelope_trailer");

    let b1 = datafile_edi::read_segments("GS*PO~IEA*1~");
    assert(!b1.ok && b1.rc == 1);
    let b2 = datafile_edi::read_segments("ISA*00~GS*PO");
    assert(!b2.ok && b2.rc == 2);
    assert(datafile_edi::edi_diagnostic(0) == "ok");
    assert(datafile_edi::edi_diagnostic(1) == "missing_isa_envelope_start");
    assert(datafile_edi::edi_diagnostic(2) == "unterminated_edi_segment");
    print("E2E OK");
}
