namespace distributed_saga_core;

import std;

inline fn all_pass(ok_steps: const bool[:], n: i64) -> bool {
    for i in 0..n { if !ok_steps[i] { return false; } }
    return true;
}
