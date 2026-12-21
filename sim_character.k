namespace sim_character;

import std;
import .internal.sim_character_core;

struct CharMoveSpec {
    pos_x:           i64 = 0,
    move_dx:         i64 = 10,
    slope_deg:       i64 = 30,
    max_slope_deg:   i64 = 45,
    step_height:     i64 = 20,
    max_step_height: i64 = 30,
}

struct CharMoveResult {
    ok:      bool = false,
    rc:      i64  = 0,
    new_x:   i64  = 0,
    blocked: bool = false,
}

inline fn character_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_slope_angle"; }
    if rc == 2 { return "negative_step_height"; }
    return "unknown_error";
}

inline fn move_controller(req: CharMoveSpec&) -> CharMoveResult {
    if req.slope_deg < 0 || req.slope_deg > 90 || req.max_slope_deg < 0 || req.max_slope_deg > 90 {
        return CharMoveResult { ok: false, rc: 1, .. };
    }
    if req.step_height < 0 || req.max_step_height < 0 {
        return CharMoveResult { ok: false, rc: 2, .. };
    }
    let blocked = (req.slope_deg > req.max_slope_deg) || (req.step_height > req.max_step_height);
    return CharMoveResult {
        ok:      true,
        rc:      0,
        new_x:   sim_character_core::apply_move(req.pos_x, req.move_dx, blocked),
        blocked: blocked,
    };
}
