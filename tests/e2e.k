import std;
import error_codes from "..";

fn main() {
    var r = error_codes::Registry { .. };
    assert(error_codes::count(r) == 0 && !error_codes::contains(r, 2));
    assert(error_codes::register_code(r, 2, "missing") && !error_codes::register_code(r, 2, "dup"));
    assert(error_codes::contains(r, 2) && error_codes::lookup(r, 2) == "missing" && error_codes::lookup_id(r, "missing") == 2 && error_codes::lookup_id(r, "none") == 0);
    assert(error_codes::register_code(r, 5, "denied") && error_codes::count(r) == 2);
    assert(error_codes::unregister(r, 2) && !error_codes::contains(r, 2) && error_codes::count(r) == 1 && error_codes::lookup(r, 5) == "denied");
    assert(!error_codes::unregister(r, 2));
    error_codes::clear(r);
    assert(error_codes::count(r) == 0 && !error_codes::contains(r, 5));
    print("E2E OK");
}
