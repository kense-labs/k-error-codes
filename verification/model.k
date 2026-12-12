import std;
import error_codes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 80 { var r = error_codes::Registry { .. }; let a = i / 10 + 1; let b = i % 10; error_codes::register_code(r, a, "a"); let ok = error_codes::register_code(r, b, "b"); law(i, b != 0 && b != a, ok, error_codes::lookup(r, a) == "a" && r.n == (if ok { 2 } else { 1 })); }
}
