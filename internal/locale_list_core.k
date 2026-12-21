namespace locale_list_core;

inline fn needs_conjunction(count: i64, mode: i64) -> bool {
    return count >= 2 && (mode == 0 || mode == 1);
}
