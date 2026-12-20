import std;
import datafile_jsonld from "..";

fn main() {
    let d = "{\"@context\":\"schema\",\"@id\":\"item1\",\"@type\":\"Book\"}";
    let r = datafile_jsonld::expand_document(d);
    assert(r.ok && r.has_type && r.property_count == 3);

    let bad = datafile_jsonld::expand_document("{\"@context\":\"schema\"}");
    assert(!bad.ok && bad.rc == 3);
    assert(datafile_jsonld::jsonld_diagnostic(bad.rc) == "missing_jsonld_id");
    print("E2E OK");
}
