include <config/brennkammer_params.scad>

use <modules/holder/pfunnel_insert.scad>

pfunnel_fit_clearance = 0.25;
pfunnel_plug_height = 4;
pfunnel_body_height = 5;
pfunnel_body_radius_offset = 1.4;
pfunnel_wall_thickness = 1.6;
pfunnel_floor_thickness = 2;
pfunnel_center_tube_outer_radius_ratio = 0.42;
pfunnel_center_tube_wall_thickness = 1.2;
pfunnel_center_tube_top_clearance = 1.2;
pfunnel_center_flow_radius = 3.8;
pfunnel_color = [0.65, 0.65, 0.7];

pfunnel_insert(
  central_chamber_cutout_radius,
  pfunnel_fit_clearance,
  pfunnel_plug_height,
  pfunnel_body_height,
  pfunnel_body_radius_offset,
  pfunnel_wall_thickness,
  pfunnel_floor_thickness,
  pfunnel_center_tube_outer_radius_ratio,
  pfunnel_center_tube_wall_thickness,
  pfunnel_center_tube_top_clearance,
  pfunnel_center_flow_radius,
  pfunnel_color
);
