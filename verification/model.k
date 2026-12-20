import std;
import os_winservice from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for win in 0..2 {
        for acc in 0..2 {
            for st in 0..9 {
                let exp = win == 1 && acc == 1 && st >= 1 && st <= 7;
                let r = os_winservice::query_service(win == 1, acc == 1, st);
                let post = if exp { r.rc == 0 && r.scm_state == st && r.running == (st == 4) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
