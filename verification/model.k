import std;
import distributed_saga from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 1..4 {
        for mask in 0..8 {
            var s: bool[3] = [false; 3];
            for i in 0..3 { s[i] = (mask & (1 << i)) != 0; }
            var done: i64 = 0;
            var all_ok = true;
            for i in 0..n {
                if s[i] { done += 1; } else { all_ok = false; break; }
            }
            let r = distributed_saga::compensate(s[..], n);
            let post = if all_ok {
                r.rc == 0 && r.completed == n && r.compensated == 0 && r.net_effects == n
            } else {
                r.rc == 2 && r.completed == done && r.compensated == done && r.net_effects == 0
            };
            law(idx, all_ok, r.ok, post);
            idx += 1;
        }
    }
}
