import std;
import locale_list from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt_i in 0..6 {
        for mode in 0..4 {
            let cnt = cnt_i - 1;
            let exp = cnt >= 0 && mode >= 0 && mode <= 2;
            let r = locale_list::format_list(cnt, mode);
            let ec = if !exp { 0 } else if mode == 2 { if cnt >= 2 { cnt - 1 } else { 0 } } else { if cnt >= 3 { cnt - 2 } else { 0 } };
            let econj = exp && mode <= 1 && cnt >= 2;
            let post = if exp {
                r.rc == 0 && r.commas == ec && r.has_conjunction == econj
            } else {
                r.rc == 1 && r.commas == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
