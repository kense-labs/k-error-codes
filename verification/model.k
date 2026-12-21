import std;
import error_codes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var r = error_codes::Registry { .. };
    for i in 80 {
        error_codes::clear(r);
        let a = i / 10 + 1;
        let b = i % 10;
        error_codes::register_code(r, a, "a");
        let ok = error_codes::register_code(r, b, "b");
        let post = error_codes::contains(r, a) && error_codes::lookup(r, a) == "a" && error_codes::lookup_id(r, "a") == a && error_codes::count(r) == (if ok { 2 } else { 1 });
        law(i, b != 0 && b != a, ok, post);
    }
    error_codes::clear(r);
    error_codes::register_code(r, 10, "io");
    error_codes::register_code(r, 20, "net");
    let removed = error_codes::unregister(r, 10);
    law(80, true, removed, error_codes::count(r) == 1 && !error_codes::contains(r, 10) && error_codes::lookup(r, 20) == "net");
    error_codes::clear(r);
    law(81, true, error_codes::count(r) == 0, !error_codes::contains(r, 20));
}
