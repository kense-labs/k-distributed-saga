import std;
import distributed_saga from "..";

fn main() {
    let ok_s: bool[3] = [true, true, true];
    let r1 = distributed_saga::compensate(ok_s[..], 3);
    assert(r1.ok && r1.completed == 3 && r1.compensated == 0 && r1.net_effects == 3);

    let fail_s: bool[3] = [true, true, false];
    let r2 = distributed_saga::compensate(fail_s[..], 3);
    assert(!r2.ok && r2.rc == 2 && r2.completed == 2 && r2.compensated == 2 && r2.net_effects == 0);
    assert(distributed_saga::saga_diagnostic(r2.rc) == "saga step failed; completed prefix compensated in reverse");
    // edge coverage
    let inv = distributed_saga::compensate(ok_s[..], 0);
    assert(!inv.ok && inv.rc == 1 && distributed_saga::saga_diagnostic(inv.rc) == "invalid saga step count");
    print("E2E OK");
}
