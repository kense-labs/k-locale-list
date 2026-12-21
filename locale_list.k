namespace locale_list;

import std;
import .internal.locale_list_core;

struct ListFormat {
    ok:              bool = false,
    rc:              i64  = 0,
    commas:          i64  = 0,
    has_conjunction: bool = false,
}

inline fn list_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_list_mode_or_count"; }
    return "unknown_error";
}

// mode: 0=conjunction("and"), 1=disjunction("or"), 2=unit(comma only)
inline fn format_list(count: i64, mode: i64) -> ListFormat {
    if count < 0 || mode < 0 || mode > 2 {
        return ListFormat { ok: false, rc: 1, .. };
    }
    if mode == 2 {
        let c = if count >= 2 { count - 1 } else { 0 };
        return ListFormat { ok: true, rc: 0, commas: c, has_conjunction: false };
    }
    let commas = if count >= 3 { count - 2 } else { 0 };
    return ListFormat { ok: true, rc: 0, commas: commas, has_conjunction: locale_list_core::needs_conjunction(count, mode) };
}
