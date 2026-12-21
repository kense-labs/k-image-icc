namespace image_icc;

import std;
import .internal.image_icc_core;

struct IccProfileSpec {
    profile_size: i64 = 128,
    intent:       i64 = 0,
    r:            i64 = 0,
    g:            i64 = 0,
    b:            i64 = 0,
}

struct IccConvertResult {
    ok: bool = false,
    rc: i64  = 0,
    x:  i64  = 0,
    y:  i64  = 0,
    z:  i64  = 0,
}

inline fn icc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_icc_signature"; }
    if rc == 2 { return "invalid_rendering_intent"; }
    if rc == 3 { return "invalid_rgb_channel_range"; }
    return "unknown_error";
}

inline fn convert_profile(sig: const u8[:], req: IccProfileSpec&) -> IccConvertResult {
    if sig != "acsp" || req.profile_size < 128 {
        return IccConvertResult { ok: false, rc: 1, .. };
    }
    if req.intent < 0 || req.intent > 3 {
        return IccConvertResult { ok: false, rc: 2, .. };
    }
    if req.r < 0 || req.r > 1000 || req.g < 0 || req.g > 1000 || req.b < 0 || req.b > 1000 {
        return IccConvertResult { ok: false, rc: 3, .. };
    }
    return IccConvertResult {
        ok: true,
        rc: 0,
        x:  image_icc_core::srgb_to_xyz_x(req.r, req.g, req.b),
        y:  image_icc_core::srgb_to_xyz_y(req.r, req.g, req.b),
        z:  image_icc_core::srgb_to_xyz_z(req.r, req.g, req.b),
    };
}
