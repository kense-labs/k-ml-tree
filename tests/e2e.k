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

    let s1 = [1.0];
    let y1 = [0];
    let b1 = ml_tree::split_node(s1[..], y1[..]);
    assert(!b1.ok && b1.rc == 1);
    let ybad = [0, 2];
    let x2 = [1.0, 2.0];
    let b2 = ml_tree::split_node(x2[..], ybad[..]);
    assert(!b2.ok && b2.rc == 2);
    assert(ml_tree::tree_diagnostic(0) == "ok");
    assert(ml_tree::tree_diagnostic(1) == "need at least 2 labeled samples");
    assert(ml_tree::tree_diagnostic(2) == "labels must be binary (0 or 1)");
    print("E2E OK");
}
