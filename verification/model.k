import std;
import sim_character from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let slopes: i64[4] = [-5, 30, 60, 100];
    let steps:  i64[2] = [10, 40];
    for si in 0..4 {
        for hi in 0..2 {
            let sl = slopes[si];
            let st = steps[hi];
            var c = sim_character::CharMoveSpec { pos_x: 10, move_dx: 5, slope_deg: sl, max_slope_deg: 45, step_height: st, max_step_height: 20 };
            let res = sim_character::move_controller(c);
            let exp = sl >= 0 && sl <= 90;
            let exp_blk = sl > 45 || st > 20;
            let post = if exp {
                res.rc == 0 && res.blocked == exp_blk && res.new_x == (if exp_blk { 10 } else { 15 })
            } else {
                res.rc > 0 && res.new_x == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
