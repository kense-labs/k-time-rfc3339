namespace time_rfc3339;

import std;

const CUM_DAYS: i64[12] = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
const POW10:    i64[10] = [1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1];
inline fn d2(a: u8, b: u8) -> i64 {
    let x = (a as i64) - 48; let y = (b as i64) - 48;
    return if x >= 0 && x <= 9 && y >= 0 && y <= 9 { x * 10 + y } else { -1 };
}
inline fn d4(a: u8, b: u8, c: u8, d: u8) -> i64 {
    let hi = d2(a, b); let lo = d2(c, d);
    return if hi >= 0 && lo >= 0 { hi * 100 + lo } else { -1 };
}
inline fn parse_timestamp(s: const u8[:]) -> i64, i64, bool {
    if s.len < 20 || s[4] != '-' || s[7] != '-' || (s[10] != 'T' && s[10] != 't') || s[13] != ':' || s[16] != ':' { return 0, 0, false; }
    let y = d4(s[0], s[1], s[2], s[3]);
    let m = d2(s[5], s[6]);
    let d = d2(s[8], s[9]);
    let h = d2(s[11], s[12]);
    let mi = d2(s[14], s[15]);
    let sec = d2(s[17], s[18]);
    if y < 1 || m < 1 || m > 12 || h < 0 || h >= 24 || mi < 0 || mi >= 60 || sec < 0 || sec >= 60 { return 0, 0, false; }
    var days: i64[12] = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    if y % 4 == 0 && (y % 100 != 0 || y % 400 == 0) { days[1] = 29; }
    if d <= 0 || d > days[m - 1] { return 0, 0, false; }
    let z = y - 1;
    let n = z * 365 + (z >> 2) - z / 100 + z / 400 + CUM_DAYS[m - 1] + (if m > 2 && days[1] == 29 { 1 } else { 0 }) + d - 1 - 719162;
    var ns = 0; var i = 19;
    if s[i] == '.' {
        i += 1; let a = i; var frac = 0;
        while i < s.len && s[i] >= '0' && s[i] <= '9' { frac = frac * 10 + ((s[i] as i64) - 48); i += 1; }
        let len = i - a;
        if len <= 0 || len > 9 { return 0, 0, false; }
        ns = frac * POW10[len];
    }
    let p = i;
    if p < 0 || p >= s.len { return 0, 0, false; }
    var off = 0;
    let rem = s.len - p;
    if rem != 1 || (s[p] != 'Z' && s[p] != 'z') {
        if rem != 6 || p + 5 >= s.len || (s[p] != '+' && s[p] != '-') || s[p + 3] != ':' { return 0, 0, false; }
        let hh = d2(s[p + 1], s[p + 2]); let mm = d2(s[p + 4], s[p + 5]);
        if hh < 0 || hh >= 24 || mm < 0 || mm >= 60 { return 0, 0, false; }
        off = (hh * 60 + mm) * 60; if s[p] == '-' { off = -off; }
    }
    return n * 86400 + h * 3600 + mi * 60 + sec - off, ns, true;
}
