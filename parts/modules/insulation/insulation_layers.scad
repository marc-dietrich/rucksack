use <../chamber/chamber.scad>

module insulation_metal_frame(
    base_outer_size,
    base_corner_radius,
    frame_height,
    frame_gap,
    frame_wall_thickness,
    frame_color = undef
) {
    frame_outer_size = base_outer_size + 2 * (frame_gap + frame_wall_thickness);
    frame_corner_radius = base_corner_radius + frame_gap + frame_wall_thickness;

    chamber(
        frame_outer_size,
        frame_height,
        frame_wall_thickness,
        frame_corner_radius,
        frame_color
    );
}

module insulation_shell(
    base_outer_size,
    base_corner_radius,
    shell_height,
    frame_gap,
    frame_wall_thickness,
    shell_gap,
    shell_thickness,
    shell_color = undef
) {
    shell_outer_size = base_outer_size + 2 * (frame_gap + frame_wall_thickness + shell_gap + shell_thickness);
    shell_corner_radius = base_corner_radius + frame_gap + frame_wall_thickness + shell_gap + shell_thickness;

    chamber(
        shell_outer_size,
        shell_height,
        shell_thickness,
        shell_corner_radius,
        shell_color
    );
}
