namespace ml_tree;

import std;
import .internal.ml_tree_core;

struct SplitResult {
    ok:        bool = false,
    rc:        i64  = 0,
    threshold: f64  = 0.0,
    gain:      f64  = 0.0,
    left_n:    i64  = 0,
    right_n:   i64  = 0,
}

inline fn tree_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least 2 labeled samples"; }
    if rc == 2 { return "labels must be binary (0 or 1)"; }
    return "no valid feature split exists";
}

inline fn split_node(xs: const f64[:], ys: const i64[:]) -> SplitResult {
    let n = xs.len;
    if n < 2 || ys.len != n {
        return SplitResult { ok: false, rc: 1, .. };
    }
    var total_pos: i64 = 0;
    for i in 0..n {
        if ys[i] != 0 && ys[i] != 1 { return SplitResult { ok: false, rc: 2, .. }; }
        total_pos += ys[i];
    }
    let parent_gini = ml_tree_core::gini_binary(total_pos, n);
    var found = false;
    var best = SplitResult { .. };
    for i in 0..n {
        let th = xs[i];
        var ln: i64 = 0;
        var lp: i64 = 0;
        for j in 0..n {
            if xs[j] <= th {
                ln += 1;
                lp += ys[j];
            }
        }
        let rn = n - ln;
        if ln > 0 && rn > 0 {
            let rp = total_pos - lp;
            let wg = ((ln * 1.0) * ml_tree_core::gini_binary(lp, ln) + (rn * 1.0) * ml_tree_core::gini_binary(rp, rn)) / (n * 1.0);
            let gain = parent_gini - wg;
            if !found || gain > best.gain {
                found = true;
                best = SplitResult { ok: true, rc: 0, threshold: th, gain: gain, left_n: ln, right_n: rn };
            }
        }
    }
    if !found {
        return SplitResult { ok: false, rc: 3, .. };
    }
    return best;
}
