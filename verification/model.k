import std;
import game_rollback from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tgts: i64[5] = [10, 13, 18, 20, 22];
    for ti in 0..5 {
        for w_ok in 0..2 {
            let tgt = tgts[ti];
            let ws: i64 = if w_ok == 1 { 8 } else { 0 };
            var rb = game_rollback::RollbackSpec { latest_tick: 20, window_size: ws };
            let res = game_rollback::restore_tick(rb, tgt);
            let exp = (w_ok == 1) && (tgt >= 13 && tgt <= 20);
            let post = if exp {
                res.rc == 0 && res.restored_tick == tgt && res.resim_frames == 20 - tgt
            } else {
                res.rc > 0 && res.resim_frames == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
