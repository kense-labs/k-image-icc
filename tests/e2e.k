import std;
import image_icc from "..";

fn main() {
    var p = image_icc::IccProfileSpec { profile_size: 256, intent: 0, r: 1000, g: 1000, b: 1000 };
    let r = image_icc::convert_profile("acsp", p);
    assert(r.ok && r.rc == 0 && r.x == 950 && r.y == 1000 && r.z == 1089);

    var bad = image_icc::IccProfileSpec { profile_size: 256, intent: 4, r: 500, g: 500, b: 500 };
    let e = image_icc::convert_profile("acsp", bad);
    assert(!e.ok && e.rc == 2);
    assert(image_icc::icc_diagnostic(e.rc) == "invalid_rendering_intent");

    var p2 = image_icc::IccProfileSpec { profile_size: 128, intent: 3, r: 1000, g: 0, b: 0 };
    let r2 = image_icc::convert_profile("acsp", p2);
    assert(r2.ok && r2.x == 412 && r2.y == 212 && r2.z == 19);
    print("E2E OK");
}
