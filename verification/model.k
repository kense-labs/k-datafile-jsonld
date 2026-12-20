import std;
import datafile_jsonld from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "{\"@context\":\"a\",\"@id\":\"1\"}",
        "{\"@context\":\"a\",\"@id\":\"1\",\"@type\":\"T\"}",
        "{\"@context\":\"s\",\"@id\":\"u\",\"k\":\"v\"}",
        "{\"@context\":\"a\"}",
        "{\"@id\":\"1\"}",
        "{}",
        "[]",
        "",
        "{\"@context\":\"x\",\"@id\":\"y\",\"@type\":\"Person\",\"n\":\"Roy\"}",
        "{\"@context\":\"x\",\"@id\":\"z\"}",
        "\"@context\":\"a\",\"@id\":\"1\"",
        "{\"@context\":\"a\",\"@id\":\"1\"",
        "{\"@context\":\"c\",\"@id\":\"i\"}",
        "{\"@context\":\"c\",\"@type\":\"T\"}",
        "{\"@context\":\"c\",\"@id\":\"i\",\"@type\":\"Org\"}",
        "{\"foo\":\"bar\"}",
    ];
    let exps: const bool[16] = [
        true, true, true,
        false, false, false, false, false,
        true, true, false, false, true, false, true, false,
    ];
    for i in 0..16 {
        let r = datafile_jsonld::expand_document(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.property_count >= 2 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
