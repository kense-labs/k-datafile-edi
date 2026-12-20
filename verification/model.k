import std;
import datafile_edi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "ISA*00~IEA*1~",
        "ISA*00~ST*850~IEA*1~",
        "ISA*00~GS*IN~ST*810~SE*1~IEA*1~",
        "ISA*01~N1*BY~IEA*1~",
        "ISA*00~GS*IN~",
        "ISA*00~IEA*1",
        "GS*IN~IEA*1~",
        "",
        "ISA~IEA*1~",
        "ISA*00~ST*850~SE*1~IEA*1~",
        "ISA*00~A~B~C~IEA*1~",
        "ISA*00~A~B~",
        "ISA*00~IEA*0~",
        "UNB*1~UNZ*1~",
        "ISA*00~BEG*1~IEA*1~",
        "ISA*00~BEG*1~IEA*1",
    ];
    let exps: const bool[16] = [
        true, true, true, true,
        false, false, false, false, false,
        true, true, false, true, false, true, false,
    ];
    for i in 0..16 {
        let r = datafile_edi::read_segments(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.segment_count >= 2 && r.last_good_offset == docs[i].len } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
