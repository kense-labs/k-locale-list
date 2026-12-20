import std;
import locale_list from "..";

fn main() {
    let r = locale_list::format_list(4, 0);
    assert(r.ok && r.commas == 2 && r.has_conjunction);

    let bad = locale_list::format_list(-1, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_list::list_diagnostic(bad.rc) == "invalid_list_mode_or_count");

    let two = locale_list::format_list(2, 1);
    assert(two.ok && two.commas == 0 && two.has_conjunction);
    assert(locale_list::list_diagnostic(0) == "ok");
    assert(locale_list::list_diagnostic(1) == "invalid_list_mode_or_count");
    assert(locale_list::list_diagnostic(99) == "unknown_error");
    let cov_u = locale_list::format_list(3, 2);
    assert(cov_u.ok && cov_u.commas == 2 && !cov_u.has_conjunction);
    print("E2E OK");
}
