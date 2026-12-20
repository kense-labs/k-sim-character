import std;
import sim_character from "..";

fn main() {
    var c = sim_character::CharMoveSpec { pos_x: 10, move_dx: 5, slope_deg: 30, max_slope_deg: 45, step_height: 10, max_step_height: 20 };
    let r = sim_character::move_controller(c);
    assert(r.ok && !r.blocked && r.new_x == 15);

    var steep = sim_character::CharMoveSpec { pos_x: 10, move_dx: 5, slope_deg: 60, max_slope_deg: 45, step_height: 10, max_step_height: 20 };
    let rs = sim_character::move_controller(steep);
    assert(rs.ok && rs.blocked && rs.new_x == 10);

    var bad = sim_character::CharMoveSpec { pos_x: 0, move_dx: 5, slope_deg: 100, max_slope_deg: 45, step_height: 0, max_step_height: 20 };
    let e = sim_character::move_controller(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_character::character_diagnostic(e.rc) == "invalid_slope_angle");
    assert(sim_character::character_diagnostic(0) == "ok");
    assert(sim_character::character_diagnostic(1) == "invalid_slope_angle");
    assert(sim_character::character_diagnostic(2) == "negative_step_height");
    assert(sim_character::character_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_character::CharMoveSpec { pos_x: 10, move_dx: 5, slope_deg: 30, max_slope_deg: 45, step_height: -1, max_step_height: 20 };
    let cov_r_1 = sim_character::move_controller(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
