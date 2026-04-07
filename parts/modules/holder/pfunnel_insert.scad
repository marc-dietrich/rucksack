module pfunnel_insert(
  chamber_radius,
  fit_clearance = 0.25,
  plug_height = 8,
  body_height = 40,
  body_radius_offset = 1.4,
  wall_thickness = 1.6,
  floor_thickness = 2,
  center_tube_outer_radius_ratio = 0.42,
  center_tube_wall_thickness = 1.2,
  center_tube_top_clearance = 1.2,
  center_flow_radius = 1.8,
  pfunnel_color = undef
) {
  eps = 0.2;
  plug_radius = max(chamber_radius - fit_clearance, 0.5);
  body_outer_radius = plug_radius + body_radius_offset;
  body_inner_radius = max(body_outer_radius - wall_thickness, 0.5);
  cavity_height = max(body_height - floor_thickness, eps);
  center_tube_outer_radius = max(min(body_inner_radius * center_tube_outer_radius_ratio, body_inner_radius - wall_thickness), 0.8);
  center_tube_inner_radius = max(center_tube_outer_radius - center_tube_wall_thickness, 0.4);
  center_tube_height = max(cavity_height - center_tube_top_clearance, eps);
  center_flow_cutout_radius = min(center_flow_radius, center_tube_inner_radius - 0.2);
  total_height = plug_height + body_height;

  module pfunnel_shape() {
    difference() {
      union() {
        cylinder(h = plug_height, r = plug_radius);
        translate([0, 0, plug_height])
          cylinder(h = body_height, r = body_outer_radius);

        translate([0, 0, plug_height + floor_thickness])
          cylinder(h = center_tube_height, r = center_tube_outer_radius);
      }

      translate([0, 0, plug_height + floor_thickness])
        difference() {
          cylinder(h = cavity_height + eps, r = body_inner_radius);
          translate([0, 0, -eps])
            cylinder(h = cavity_height + 2 * eps, r = center_tube_outer_radius);
        }

      translate([0, 0, plug_height + floor_thickness - eps])
        cylinder(h = center_tube_height + 2 * eps, r = center_tube_inner_radius);

      translate([0, 0, -eps])
        cylinder(h = total_height + 2 * eps, r = center_flow_cutout_radius);
    }
  }

  if (is_undef(pfunnel_color)) {
    pfunnel_shape();
  } else {
    color(pfunnel_color)
      pfunnel_shape();
  }
}
