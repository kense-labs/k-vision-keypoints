import std;
import vision_keypoints from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let img = [0, 0, 0, 0, 20, 0, 0, 0, 0];
    let ths = [0, 1, 20, 30];
    for ti in 0..4 {
        let th = ths[ti];
        for w_ok in 0..2 {
            let w: i64 = if w_ok == 1 { 3 } else { 2 };
            let res = vision_keypoints::detect_features(img[..], w, 3, th);
            let expected = w_ok == 1 && th >= 1;
            let post = if expected {
                res.rc == 0 && res.count == (if th <= 20 { 1 } else { 0 })
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
