import std;
import vision_keypoints from "..";

fn main() {
    let img = [
        0, 0, 0,
        0, 50, 0,
        0, 0, 0,
    ];
    let r = vision_keypoints::detect_features(img[..], 3, 3, 10);
    assert(r.ok && r.count == 1 && r.best_x == 1 && r.best_y == 1 && r.best_score == 50);

    let bad = vision_keypoints::detect_features(img[0..4], 2, 2, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_keypoints::keypoints_diagnostic(bad.rc) == "require image >= 3x3 (<=64 px) and positive threshold");
    print("E2E OK");
}
