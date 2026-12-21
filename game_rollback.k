namespace game_rollback;

import std;
import .internal.game_rollback_core;

struct RollbackSpec {
    latest_tick: i64 = 20,
    window_size: i64 = 8,
}

struct RollbackResult {
    ok:            bool = false,
    rc:            i64  = 0,
    restored_tick: i64  = 0,
    resim_frames:  i64  = 0,
}

inline fn rollback_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_rollback_window"; }
    if rc == 2 { return "target_tick_outside_window"; }
    return "unknown_error";
}

inline fn restore_tick(req: RollbackSpec&, target_tick: i64) -> RollbackResult {
    if req.latest_tick < 0 || req.window_size <= 0 || req.window_size > 64 {
        return RollbackResult { ok: false, rc: 1, .. };
    }
    let min_tick = game_rollback_core::oldest_kept_tick(req.latest_tick, req.window_size);
    if target_tick < min_tick || target_tick > req.latest_tick {
        return RollbackResult { ok: false, rc: 2, .. };
    }
    return RollbackResult {
        ok:            true,
        rc:            0,
        restored_tick: target_tick,
        resim_frames:  req.latest_tick - target_tick,
    };
}
