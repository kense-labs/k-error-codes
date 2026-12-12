import std;
import error_codes from "..";

fn main() {
    var r = error_codes::Registry { .. }; assert(error_codes::register_code(r, 2, "missing") && !error_codes::register_code(r, 2, "dup") && error_codes::lookup(r, 2) == "missing");
    print("E2E OK");
}
