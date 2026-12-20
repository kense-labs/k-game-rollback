import std;
import game_rollback from "..";

fn main() {
    var rb = game_rollback::RollbackSpec { latest_tick: 20, window_size: 8 };
    let r = game_rollback::restore_tick(rb, 15);
    assert(r.ok && r.restored_tick == 15 && r.resim_frames == 5);

    let e = game_rollback::restore_tick(rb, 10);
    assert(!e.ok && e.rc == 2);
    assert(game_rollback::rollback_diagnostic(e.rc) == "target_tick_outside_window");
    assert(game_rollback::rollback_diagnostic(0) == "ok");
    assert(game_rollback::rollback_diagnostic(1) == "invalid_rollback_window");
    assert(game_rollback::rollback_diagnostic(2) == "target_tick_outside_window");
    assert(game_rollback::rollback_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_rollback::RollbackSpec { latest_tick: -1, window_size: 8 };
    let cov_r_1 = game_rollback::restore_tick(cov_s_1, 15);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
