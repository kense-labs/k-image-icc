import std;
import image_icc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for si in 0..2 {
        for intent in 0..5 {
            for sz_ok in 0..2 {
                for c_ok in 0..2 {
                    let sig = if si == 0 { "acsp" } else { "xxxx" };
                    let sz: i64 = if sz_ok == 1 { 128 } else { 64 };
                    let rv: i64 = if c_ok == 1 { 1000 } else { 1200 };
                    var spec = image_icc::IccProfileSpec { profile_size: sz, intent: intent, r: rv, g: 0, b: 0 };
                    let res = image_icc::convert_profile(sig, spec);
                    let exp = (si == 0) && (sz_ok == 1) && (intent <= 3) && (c_ok == 1);
                    let post = if exp {
                        res.rc == 0 && res.x == 412 && res.y == 212
                    } else {
                        res.rc > 0 && res.x == 0 && res.y == 0
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
