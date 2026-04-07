module pfunnel_stainless_adapter(
  chamber_radius,
  fit_clearance = 0.25,
  plug_height = 4,
  adapter_height = 5,
  adapter_radius_offset = 1.4,
  ball_bed_radius_xy = 8,
  ball_bed_radius_z = 8,
  ball_bed_depth = undef,
  ball_bed_clearance = 0.3,
  ball_bed_rim_thickness = 1.2,
  center_flow_radius = 3.8,
  use_center_flow = true,
  adapter_color = undef
) {
  eps = 0.2;
  plug_radius = max(chamber_radius - fit_clearance, 0.5);
  safe_ball_bed_inner_radius_xy = max(ball_bed_radius_xy + ball_bed_clearance, 0.8);
  safe_ball_bed_inner_radius_z = max(ball_bed_radius_z + ball_bed_clearance, 0.8);
  max_ball_bed_depth = min(adapter_height, safe_ball_bed_inner_radius_z);
  requested_ball_bed_depth = is_undef(ball_bed_depth)
    ? safe_ball_bed_inner_radius_z * 0.55
    : ball_bed_depth;
  safe_ball_bed_depth = is_undef(ball_bed_depth)
    ? min(safe_ball_bed_inner_radius_z * 0.55, max_ball_bed_depth)
    : min(max(ball_bed_depth, 0.6), max_ball_bed_depth);
  adapter_outer_radius = max(
    plug_radius + adapter_radius_offset,
    safe_ball_bed_inner_radius_xy + ball_bed_rim_thickness
  );
  top_z = plug_height + adapter_height;
  bed_center_z = top_z + safe_ball_bed_inner_radius_z - safe_ball_bed_depth;
  requested_center_flow_radius = center_flow_radius;
  safe_center_flow_radius = min(max(center_flow_radius, 0.8), safe_ball_bed_inner_radius_xy - 0.3);
  total_height = top_z;

  if (requested_ball_bed_depth != safe_ball_bed_depth) {
    echo("ball_bed_depth clamped", requested_ball_bed_depth, "->", safe_ball_bed_depth);
  }

  if (requested_center_flow_radius != safe_center_flow_radius) {
    echo("center_flow_radius clamped", requested_center_flow_radius, "->", safe_center_flow_radius);
  }

  module adapter_shape() {
    difference() {
      union() {
        cylinder(h = plug_height, r = plug_radius);
        translate([0, 0, plug_height])
          cylinder(h = adapter_height, r = adapter_outer_radius);
      }

      translate([0, 0, top_z])
      translate([0, 0, bed_center_z - top_z])
        scale([safe_ball_bed_inner_radius_xy, safe_ball_bed_inner_radius_xy, safe_ball_bed_inner_radius_z])
          sphere(r = 1);

      if (use_center_flow) {
        translate([0, 0, -eps])
          cylinder(h = total_height + 2 * eps, r = safe_center_flow_radius);
      }
    }
  }

  if (is_undef(adapter_color)) {
    adapter_shape();
  } else {
    color(adapter_color)
      adapter_shape();
  }
}

module pfunnel_clay_adapter(
  chamber_radius,
  fit_clearance = 0.25,
  plug_height = 4,
  adapter_height = 5,
  adapter_radius_offset = 1.4,
  ball_bed_radius = 8,
  ball_bed_radius_z = undef,
  ball_bed_depth = undef,
  ball_bed_clearance = 0.3,
  ball_bed_rim_thickness = 1.2,
  center_flow_radius = 3.8,
  adapter_color = undef
) {
  resolved_ball_bed_radius_z = is_undef(ball_bed_radius_z) ? ball_bed_radius : ball_bed_radius_z;

  pfunnel_stainless_adapter(
    chamber_radius,
    fit_clearance,
    plug_height,
    adapter_height,
    adapter_radius_offset,
    ball_bed_radius,
    resolved_ball_bed_radius_z,
    ball_bed_depth,
    ball_bed_clearance,
    ball_bed_rim_thickness,
    center_flow_radius,
    true,
    adapter_color
  );
}
