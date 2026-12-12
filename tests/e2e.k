import std;
import time_rfc3339 from "..";

fn main() {
    let t, n, ok = time_rfc3339::parse_timestamp("1970-01-01T07:59:59.25+08:00"); assert(ok && t == -1 && n == 250000000);
    let a, b, good = time_rfc3339::parse_timestamp("1900-02-29T00:00:00Z"); assert(!good);
    print("E2E OK");
}
