namespace vision_keypoints;

import std;
import .internal.vision_keypoints_core;

struct KeypointReport {
    ok:         bool = false,
    rc:         i64  = 0,
    count:      i64  = 0,
    best_x:     i64  = -1,
    best_y:     i64  = -1,
    best_score: i64  = 0,
}

inline fn keypoints_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "require image >= 3x3 (<=64 px) and positive threshold";
}

inline fn detect_features(img: const i64[:], w: i64, h: i64, thresh: i64) -> KeypointReport {
    if w < 3 || h < 3 || w * h > 64 || img.len != w * h || thresh < 1 {
        return KeypointReport { ok: false, rc: 1, .. };
    }
    var cnt: i64 = 0;
    var bx:  i64 = -1;
    var by:  i64 = -1;
    var bs:  i64 = 0;
    for r in 1..(h - 1) {
        for c in 1..(w - 1) {
            let v = img[r * w + c];
            if v >= thresh && vision_keypoints_core::is_local_peak(img, w, r, c) {
                cnt += 1;
                if v > bs {
                    bs = v;
                    bx = c;
                    by = r;
                }
            }
        }
    }
    return KeypointReport { ok: true, rc: 0, count: cnt, best_x: bx, best_y: by, best_score: bs };
}
