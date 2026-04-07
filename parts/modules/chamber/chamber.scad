include <../shared/rounded_square_2d.scad>

module chamber_body_2d(size, radius, thickness) {
    difference() {
        rounded_square_2d(size, radius);
        rounded_square_2d(size - 2 * thickness, max(radius - thickness, 0.01));
    }
}

module chamber(outer_size, height, wall_thickness, corner_radius, chamber_color = undef) {
    if (is_undef(chamber_color)) {
        linear_extrude(height = height, center = true)
            chamber_body_2d(outer_size, corner_radius, wall_thickness);
    } else {
        color(chamber_color)
            linear_extrude(height = height, center = true)
                chamber_body_2d(outer_size, corner_radius, wall_thickness);
    }
}
