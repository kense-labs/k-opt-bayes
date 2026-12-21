namespace opt_bayes;

import std;
import .internal.opt_bayes_core;

struct BayesPick {
    ok:         bool = false,
    rc:         i64  = 0,
    best_index: i64  = -1,
    best_ucb:   f64  = 0.0,
}

inline fn bayes_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid candidate arrays or negative kappa"; }
    return "negative posterior standard deviation";
}

inline fn suggest_next(means: const f64[:], sigmas: const f64[:], kappa: f64) -> BayesPick {
    let n = means.len;
    if n < 1 || sigmas.len != n || kappa < 0.0 {
        return BayesPick { ok: false, rc: 1, .. };
    }
    var best_i: i64 = 0;
    var best_v = 0.0;
    for i in 0..n {
        if sigmas[i] < 0.0 { return BayesPick { ok: false, rc: 2, .. }; }
        let sc = opt_bayes_core::ucb_score(means[i], sigmas[i], kappa);
        if i == 0 || sc > best_v {
            best_v = sc;
            best_i = i;
        }
    }
    return BayesPick { ok: true, rc: 0, best_index: best_i, best_ucb: best_v };
}
