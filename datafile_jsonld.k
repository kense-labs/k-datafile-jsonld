namespace datafile_jsonld;

import std;
import .internal.datafile_jsonld_core;

struct ExpandedDoc {
    ok:             bool = false,
    rc:             i64  = 0,
    has_type:       bool = false,
    property_count: i64  = 0,
}

inline fn jsonld_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "malformed_jsonld_object"; }
    if rc == 2 { return "missing_jsonld_context"; }
    return "missing_jsonld_id";
}

inline fn expand_document(doc: const u8[:]) -> ExpandedDoc {
    if doc.len < 2 || doc[0] != 123 || doc[doc.len - 1] != 125 {
        return ExpandedDoc { ok: false, rc: 1, .. };
    }
    if datafile_jsonld_core::find_sub(doc, 0, "@context") < 0 {
        return ExpandedDoc { ok: false, rc: 2, .. };
    }
    if datafile_jsonld_core::find_sub(doc, 0, "@id") < 0 {
        return ExpandedDoc { ok: false, rc: 3, .. };
    }
    let has_t = datafile_jsonld_core::find_sub(doc, 0, "@type") >= 0;
    let props = datafile_jsonld_core::count_colons(doc);
    return ExpandedDoc { ok: true, rc: 0, has_type: has_t, property_count: props };
}
