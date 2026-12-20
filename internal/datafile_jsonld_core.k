namespace datafile_jsonld_core;

import std;

fn find_sub(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            if hay[i + j] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

fn count_colons(doc: const u8[:]) -> i64 {
    var c: i64 = 0;
    for i in 0..doc.len {
        if doc[i] == 58 { c += 1; }
    }
    return c;
}
