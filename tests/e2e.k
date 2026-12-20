import std;
import game_rollback from "..";

fn main() {
    var rb = game_rollback::RollbackSpec { latest_tick: 20, window_size: 8 };
    let r = game_rollback::restore_tick(rb, 15);
    assert(r.ok && r.restored_tick == 15 && r.resim_frames == 5);

    let e = game_rollback::restore_tick(rb, 10);
    assert(!e.ok && e.rc == 2);
    assert(game_rollback::rollback_diagnostic(e.rc) == "target_tick_outside_window");
    print("E2E OK");
}
