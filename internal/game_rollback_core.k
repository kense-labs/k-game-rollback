namespace game_rollback_core;

import std;

inline fn oldest_kept_tick(latest: i64, window: i64) -> i64 {
    let raw = latest - window + 1;
    return if raw < 0 { 0 } else { raw };
}
