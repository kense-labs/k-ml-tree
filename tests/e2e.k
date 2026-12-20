import std;
import math;
import ml_tree from "..";

fn main() {
    let xs = [1.0, 2.0, 5.0, 6.0];
    let ys = [0, 0, 1, 1];
    let r = ml_tree::split_node(xs[..], ys[..]);
    assert(r.ok && abs(r.threshold - 2.0) < 1.0e-12 && abs(r.gain - 0.5) < 1.0e-12 && r.left_n == 2 && r.right_n == 2);

    let flat_x = [3.0, 3.0, 3.0];
    let y3 = [0, 1, 0];
    let bad = ml_tree::split_node(flat_x[..], y3[..]);
    assert(!bad.ok && bad.rc == 3);
    assert(ml_tree::tree_diagnostic(bad.rc) == "no valid feature split exists");
    print("E2E OK");
}
