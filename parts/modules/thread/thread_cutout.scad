module thread_cutout(diameter, depth, z_pos = 0, fn = 36) {
    translate([0, 0, z_pos])
        cylinder(h = depth + 0.2, d = diameter, center = true, $fn = fn);
}
