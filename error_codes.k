namespace error_codes;

import std;

struct Registry { ids: i64[64] = [0; 64], names: u8[..80][64] = [default<u8[..80]>(); 64], n: i64 = 0 }
inline fn contains(r: Registry&, id: i64) -> bool {
    for i in r.n { if r.ids[i & 63] == id { return true; } }
    return false;
}
inline fn lookup(r: Registry&, id: i64) -> const u8[:] {
    for i in r.n { if r.ids[i & 63] == id { return r.names[i & 63][..]; } }
    return "";
}
inline fn lookup_id(r: Registry&, name: const u8[:]) -> i64 {
    if name.len == 0 { return 0; }
    for i in r.n { if r.names[i & 63][..] == name { return r.ids[i & 63]; } }
    return 0;
}
inline fn register_code(r: Registry&, id: i64, name: const u8[:]) -> bool {
    if id <= 0 || name.len == 0 || name.len > 80 || r.n >= 64 || contains(r, id) { return false; }
    let idx = r.n & 63; r.ids[idx] = id; r.names[idx] = name; r.n += 1; return true;
}
inline fn unregister(r: Registry&, id: i64) -> bool {
    for i in r.n {
        if r.ids[i & 63] == id {
            let last = (r.n - 1) & 63;
            let cur = i & 63;
            if cur != last {
                r.ids[cur] = r.ids[last];
                r.names[cur] = r.names[last][..];
            }
            r.n -= 1;
            return true;
        }
    }
    return false;
}
inline fn count(r: Registry&) -> i64 { return r.n; }
inline fn clear(r: Registry&) { r.n = 0; }
