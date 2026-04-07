include <config/brennkammer_params.scad>

use <modules/holder/coal_plate.scad>

adapter_fit_clearance = 0.25;
adapter_radius_offset = 1.4;
adapter_ball_bed_radius_xy = 15;
adapter_ball_bed_clearance = 0.2;
adapter_ball_bed_rim_thickness = 0.2;

function pfunnel_adapter_radius() =
  max(
    central_chamber_cutout_radius - adapter_fit_clearance + adapter_radius_offset,
    adapter_ball_bed_radius_xy + adapter_ball_bed_clearance + adapter_ball_bed_rim_thickness
  );

plate_radius = pfunnel_adapter_radius();
plate_radius_extra = 3;
plate_radius_final = plate_radius + plate_radius_extra;
plate_thickness = 2;

coal_pocket_diameter = 26;
coal_holder_wall_thickness = 1.6;
coal_holder_wall_height = 14;
coal_holder_floor_thickness = 1.2;
coal_holder_slot_width = 11;
coal_holder_slot_height = 2.2;
coal_holder_slot_bottom_offset = 1.2;
coal_holder_slot_depth_extra = 15;
 
plate_color = [0.62, 0.62, 0.66];
coal_holder_color = [0.45, 0.45, 0.5];

coal_plate_with_single_holder(
  plate_radius_final,
  plate_thickness,
  coal_pocket_diameter,
  coal_holder_wall_thickness,
  coal_holder_wall_height,
  coal_holder_floor_thickness,
  coal_holder_slot_width,
  coal_holder_slot_height,
  coal_holder_slot_bottom_offset,
  coal_holder_slot_depth_extra,
  plate_color,
  coal_holder_color 
);
