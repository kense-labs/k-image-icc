namespace image_icc_core;

import std;

inline fn srgb_to_xyz_x(r: i64, g: i64, b: i64) -> i64 {
    return (4124 * r + 3576 * g + 1805 * b) / 10000;
}

inline fn srgb_to_xyz_y(r: i64, g: i64, b: i64) -> i64 {
    return (2126 * r + 7152 * g + 722 * b) / 10000;
}

inline fn srgb_to_xyz_z(r: i64, g: i64, b: i64) -> i64 {
    return (193 * r + 1192 * g + 9505 * b) / 10000;
}
