include <config/brennkammer_params.scad>

use <modules/holder/coal_plate.scad>

adapter_fit_clearance = 0.25;
adapter_radius_offset = 0;
adapter_ball_bed_radius_xy = 1;
adapter_ball_bed_clearance = 0.2;
adapter_ball_bed_rim_thickness = 0.2;

plate_bayonet_enabled = true;
plate_bayonet_lug_count = 3;
plate_bayonet_lug_width = 4.6;
plate_bayonet_lug_height = 1.4;
plate_bayonet_lug_radial_depth = 1.2;
plate_bayonet_lug_outer_margin = 0.25;
plate_bayonet_lug_drop_below_bottom = 0;
plate_bayonet_lug_mount_overlap = 1.2;
plate_bayonet_connector_height = 8;
plate_bayonet_connector_outer_radius = 14.0;
plate_bayonet_connector_wall_thickness = 1.2;
plate_bayonet_air_slot_count = 6;
plate_bayonet_air_slot_width = 2.4;
plate_bayonet_air_slot_height = 4.6;
plate_bayonet_air_slot_bottom_offset = 1.0;

show_plate_base = true;
show_coal_holder = true;
show_bayonet_connector = true;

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

module plate_base_part() {
  color(plate_color)
    cylinder(h = plate_thickness, r = plate_radius_final);
}

module coal_holder_part() {
  color(coal_holder_color)
    translate([0, 0, plate_thickness])
      coal_holder_cell(
        coal_pocket_diameter,
        coal_holder_wall_thickness,
        coal_holder_wall_height,
        coal_holder_floor_thickness,
        coal_holder_slot_width,
        coal_holder_slot_height,
        coal_holder_slot_bottom_offset,
        coal_holder_slot_depth_extra
      );
}

module bayonet_connector_part() {
  color(coal_holder_color)
    bayonet_counterpart_connector(
      target_outer_radius = plate_radius,
      lug_count = plate_bayonet_lug_count,
      lug_width = plate_bayonet_lug_width,
      lug_height = plate_bayonet_lug_height,
      lug_radial_depth = plate_bayonet_lug_radial_depth,
      lug_outer_margin = plate_bayonet_lug_outer_margin,
      lug_drop_below_bottom = plate_bayonet_lug_drop_below_bottom,
      lug_mount_overlap = plate_bayonet_lug_mount_overlap,
      connector_height = plate_bayonet_connector_height,
      connector_outer_radius = plate_bayonet_connector_outer_radius,
      connector_wall_thickness = plate_bayonet_connector_wall_thickness,
      air_slot_count = plate_bayonet_air_slot_count,
      air_slot_width = plate_bayonet_air_slot_width,
      air_slot_height = plate_bayonet_air_slot_height,
      air_slot_bottom_offset = plate_bayonet_air_slot_bottom_offset
    );
}

module coal_plate_assembly() {
  if (show_plate_base)
    plate_base_part();

  if (show_coal_holder)
    coal_holder_part();

  if (plate_bayonet_enabled && show_bayonet_connector)
    bayonet_connector_part();
}

coal_plate_assembly();
