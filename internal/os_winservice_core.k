namespace os_winservice_core;

import std;

// Win32 SERVICE_RUNNING = 4
inline fn is_running(scm_state: i64) -> bool {
    return scm_state == 4;
}
