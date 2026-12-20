import std;
import ml_tree from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 1..4 {
        for distinct in 0..2 {
            for lbl_ok in 0..2 {
                var xs: f64[>..] = [];
                var ys: i64[>..] = [];
                for i in 0..n {
                    xs.push(if distinct == 1 { i * 1.0 } else { 1.0 });
                    ys.push(if lbl_ok == 0 { 2 } else { i % 2 });
                }
                let res = ml_tree::split_node(xs[..], ys[..]);
                let expected = n >= 2 && distinct == 1 && lbl_ok == 1;
                let post = if expected {
                    res.rc == 0 && res.left_n > 0 && res.right_n > 0 && (res.left_n + res.right_n) == n && res.gain >= -1.0e-12
                } else {
                    res.rc > 0
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
