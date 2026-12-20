import std;
import os_winservice from "..";

fn main() {
    let r = os_winservice::query_service(true, true, 4);
    assert(r.ok && r.running && r.scm_state == 4);

    let nonwin = os_winservice::query_service(false, true, 4);
    assert(!nonwin.ok && nonwin.rc == 1);
    assert(os_winservice::winservice_diagnostic(nonwin.rc) == "Windows SCM unavailable on non-Windows host");

    assert(!os_winservice::query_service(true, true, 8).ok);
    print("E2E OK");
}
