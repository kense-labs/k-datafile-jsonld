import std;
import datafile_jsonld from "..";

fn main() {
    let d = "{\"@context\":\"schema\",\"@id\":\"item1\",\"@type\":\"Book\"}";
    let r = datafile_jsonld::expand_document(d);
    assert(r.ok && r.has_type && r.property_count == 3);

    let bad = datafile_jsonld::expand_document("{\"@context\":\"schema\"}");
    assert(!bad.ok && bad.rc == 3);
    assert(datafile_jsonld::jsonld_diagnostic(bad.rc) == "missing_jsonld_id");

    let b1 = datafile_jsonld::expand_document("[]");
    assert(!b1.ok && b1.rc == 1);
    let b2 = datafile_jsonld::expand_document("{\"@id\":\"1\"}");
    assert(!b2.ok && b2.rc == 2);
    assert(datafile_jsonld::jsonld_diagnostic(0) == "ok");
    assert(datafile_jsonld::jsonld_diagnostic(1) == "malformed_jsonld_object");
    assert(datafile_jsonld::jsonld_diagnostic(2) == "missing_jsonld_context");
    print("E2E OK");
}
