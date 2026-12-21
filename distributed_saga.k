namespace distributed_saga;

import std;
import .internal.distributed_saga_core;

struct SagaOutcome {
    ok:          bool = false,
    rc:          i64  = 0,
    completed:   i64  = 0,
    compensated: i64  = 0,
    net_effects: i64  = 0,
}

inline fn saga_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid saga step count"; }
    return "saga step failed; completed prefix compensated in reverse";
}

inline fn compensate(step_ok: const bool[:], n: i64) -> SagaOutcome {
    if n <= 0 || n > 8 || n > step_ok.len {
        return SagaOutcome { ok: false, rc: 1, completed: 0, compensated: 0, net_effects: 0 };
    }
    var done: i64 = 0;
    var failed = false;
    for i in 0..n {
        if step_ok[i] {
            done += 1;
        } else {
            failed = true;
            break;
        }
    }
    if !failed {
        let _all = distributed_saga_core::all_pass(step_ok, n);
        return SagaOutcome { ok: true, rc: 0, completed: done, compensated: 0, net_effects: done };
    }
    var comp: i64 = 0;
    var j = done;
    while j > 0 {
        comp += 1;
        j -= 1;
    }
    return SagaOutcome { ok: false, rc: 2, completed: done, compensated: comp, net_effects: done - comp };
}
