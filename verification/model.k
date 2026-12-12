import std;
import time_rfc3339 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { let d = i % 32; let y = 1996 + i / 32; let t, n, ok = time_rfc3339::parse_timestamp(str(y, "-02-", if d < 10 { "0" } else { "" }, d, "T00:00:00Z")); let want = d >= 1 && (d <= 28 || (d == 29 && (y == 1996 || y == 2000))); law(i, want, ok, n == 0 && t % 86400 == 0); }
}
