include <../shared/rounded_square_2d.scad>

module mesh_plate(
    plate_size,
    plate_corner_radius,
    plate_thickness,
    mesh_mode = "solid",
    mesh_pattern_pitch = 6,
    mesh_hole_diameter = 2.2,
    mesh_color = undef
) {
    module _plate_shape() {
        linear_extrude(height = plate_thickness, center = true)
            rounded_square_2d(plate_size, plate_corner_radius);
    }

    module _plate_geometry() {
        if (mesh_mode == "solid") {
            _plate_shape();
        } else {
            difference() {
                _plate_shape();
                for (x = [
                    -plate_size / 2 + mesh_pattern_pitch / 2 : mesh_pattern_pitch : plate_size / 2 - mesh_pattern_pitch / 2
                ]) {
                    for (y = [
                        -plate_size / 2 + mesh_pattern_pitch / 2 : mesh_pattern_pitch : plate_size / 2 - mesh_pattern_pitch / 2
                    ]) {
                        translate([x, y, 0])
                            cylinder(h = plate_thickness + 0.6, d = mesh_hole_diameter, center = true, $fn = 16);
                    }
                }
            }
        }
    }

    if (is_undef(mesh_color)) {
        _plate_geometry();
    } else {
        color(mesh_color)
            _plate_geometry();
    }
}
