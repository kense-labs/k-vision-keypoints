namespace vision_keypoints_core;

import std;

inline fn is_local_peak(img: const i64[:], w: i64, r: i64, c: i64) -> bool {
    let v = img[r * w + c];
    return v > img[(r - 1) * w + c] && v > img[(r + 1) * w + c] && v > img[r * w + (c - 1)] && v > img[r * w + (c + 1)];
}
