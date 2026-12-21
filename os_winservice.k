namespace os_winservice;

import std;
import .internal.os_winservice_core;

struct WinServiceInfo {
    ok:        bool = false,
    rc:        i64  = 0,
    scm_state: i64  = 0,
    running:   bool = false,
}

inline fn winservice_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "Windows SCM unavailable on non-Windows host"; }
    if rc == 2 { return "SCM access denied"; }
    return "invalid Win32 SCM service state";
}

inline fn query_service(is_windows: bool, has_access: bool, scm_state: i64) -> WinServiceInfo {
    if !is_windows {
        return WinServiceInfo { ok: false, rc: 1, .. };
    }
    if !has_access {
        return WinServiceInfo { ok: false, rc: 2, .. };
    }
    if scm_state < 1 || scm_state > 7 {
        return WinServiceInfo { ok: false, rc: 3, .. };
    }
    return WinServiceInfo { ok: true, rc: 0, scm_state: scm_state, running: os_winservice_core::is_running(scm_state) };
}
