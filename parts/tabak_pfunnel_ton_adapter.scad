include <config/brennkammer_params.scad>

use <modules/holder/pfunnel_clay_adapter.scad>

adapter_fit_clearance = 0.25;
adapter_plug_height = 4;
adapter_height = 5;
adapter_radius_offset = 1.4;
adapter_ball_bed_radius_xy = 15;
adapter_ball_bed_radius_z = 8; 
adapter_ball_bed_depth = 8;
adapter_ball_bed_clearance = 0.2;
adapter_ball_bed_rim_thickness = 0.2;
adapter_center_flow_radius = 3.8;
adapter_use_center_flow = true;
adapter_color = [0.65, 0.65, 0.7];

clay_cap_sphere_radius = 17;
clay_cap_center_z = 20;
clay_cap_flat_cut_z = 9;
clay_cap_flat_cut_margin = 1;

clay_cap_groove_ring_radius = 10;
clay_cap_groove_radius = 1.4;
clay_cap_groove_center_z = 20;

difference() {
  union() {
    pfunnel_stainless_adapter(
      chamber_radius = central_chamber_cutout_radius,
      fit_clearance = adapter_fit_clearance,
      plug_height = adapter_plug_height,
      adapter_height = adapter_height,
      adapter_radius_offset = adapter_radius_offset,
      ball_bed_radius_xy = adapter_ball_bed_radius_xy,
      ball_bed_radius_z = adapter_ball_bed_radius_z,
      ball_bed_depth = adapter_ball_bed_depth,
      ball_bed_clearance = adapter_ball_bed_clearance,
      ball_bed_rim_thickness = adapter_ball_bed_rim_thickness,
      center_flow_radius = adapter_center_flow_radius,
      use_center_flow = adapter_use_center_flow,
      adapter_color = adapter_color
    );

    difference() {
      translate([0, 0, clay_cap_center_z])
        sphere(r = clay_cap_sphere_radius);

      translate([
        -clay_cap_sphere_radius - clay_cap_flat_cut_margin,
        -clay_cap_sphere_radius - clay_cap_flat_cut_margin,
        clay_cap_flat_cut_z
      ])
        cube(size = 2 * (clay_cap_sphere_radius + clay_cap_flat_cut_margin));

      translate([0, 0, 10])
        rotate_extrude(convexity = 10, $fn = 96)
          translate([clay_cap_groove_ring_radius-2, 0, 0])
            circle(r = clay_cap_groove_radius+1.5, $fn = 48);
    }
  }

  cylinder(h = 9, r = 4);

}