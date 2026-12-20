import std;
import math;
import opt_bayes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ks = [-1.0, 0.0, 2.0];
    let mu = [2.0, 1.0];
    for ki in 0..3 {
        let k = ks[ki];
        for neg_s in 0..2 {
            let sd = if neg_s == 1 { [0.1, -0.2] } else { [0.1, 1.0] };
            let res = opt_bayes::suggest_next(mu[..], sd[..], k);
            let expected = k >= 0.0 && neg_s == 0;
            let post = if expected {
                res.rc == 0 && res.best_index == (if k == 0.0 { 0 } else { 1 })
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
