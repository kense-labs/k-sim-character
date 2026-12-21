namespace sim_character_core;

import std;

inline fn apply_move(pos: i64, delta: i64, blocked: bool) -> i64 {
    return if blocked { pos } else { pos + delta };
}
