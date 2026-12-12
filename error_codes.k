namespace error_codes;

import std;

struct Registry { ids: i64[64] = [0; 64], names: u8[..80][64] = [default<u8[..80]>(); 64], n: i64 = 0 }
fn lookup(r: Registry&, id: i64) -> const u8[:] { for i in r.n { if r.ids[i] == id { return r.names[i][..]; } } return ""; }
fn register_code(r: Registry&, id: i64, name: const u8[:]) -> bool {
    if id <= 0 || name.len == 0 || name.len > 80 || r.n == 64 || lookup(r, id).len != 0 { return false; }
    r.ids[r.n] = id; r.names[r.n] = name; r.n += 1; return true;
}
