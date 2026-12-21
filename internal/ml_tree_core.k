namespace ml_tree_core;

import std;

inline fn gini_binary(pos: i64, total: i64) -> f64 {
    if total <= 0 { return 0.0; }
    let p = (pos * 1.0) / (total * 1.0);
    return 2.0 * p * (1.0 - p);
}
