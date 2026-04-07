module coal_holder_cell(
  pocket_diameter,
  wall_thickness,
  wall_height,
  floor_thickness,
  slot_width = 4,
  slot_height = 2,
  slot_bottom_offset = 0.4,
  slot_depth_extra = 0.6
) {
  pocket_radius = pocket_diameter / 2;
  outer_radius = pocket_radius + wall_thickness;
  outer_diameter = 2 * outer_radius;
  inner_height = max(wall_height - floor_thickness + 0.2, 0.2);
  safe_slot_width = min(max(slot_width, 1), max(pocket_diameter - 0.8, 1));
  safe_slot_height = min(max(slot_height, 0.8), max(wall_height - slot_bottom_offset - 0.2, 0.8));
  safe_slot_z = min(max(slot_bottom_offset, 0), wall_height - safe_slot_height - 0.2);
  requested_slot_depth_extra = slot_depth_extra;
  safe_slot_depth_extra = min(max(slot_depth_extra, 0.2), max(pocket_radius - 0.6, 0.2));
  slot_depth = wall_thickness + 2 * safe_slot_depth_extra;
  slot_start_x = pocket_radius - safe_slot_depth_extra;

  if (requested_slot_depth_extra != safe_slot_depth_extra) {
    echo("slot_depth_extra clamped", requested_slot_depth_extra, "->", safe_slot_depth_extra);
  }

  difference() {
    cylinder(h = wall_height, r = outer_radius);

    translate([0, 0, floor_thickness])
      cylinder(h = inner_height, r = pocket_radius);

    for (angle = [0, 90, 180, 270]) {
      rotate([0, 0, angle])
        translate([slot_start_x, -safe_slot_width / 2, safe_slot_z])
          cube([slot_depth, safe_slot_width, safe_slot_height]);
    }
  }
}

module coal_plate_with_double_holder(
  plate_radius,
  plate_thickness = 2,
  desired_pocket_diameter = 12,
  holder_wall_thickness = 1.6,
  holder_wall_height = 14,
  holder_floor_thickness = 1.2,
  holder_gap = 2,
  holder_slot_width = 4,
  holder_slot_height = 2,
  holder_slot_bottom_offset = 0.4,
  holder_slot_depth_extra = 0.6,
  plate_color = undef,
  holder_color = undef
) {
  max_outer_per_holder = (2 * plate_radius - holder_gap) / 2;
  holder_outer_size = max(min(desired_pocket_diameter + 2 * holder_wall_thickness, max_outer_per_holder), 6);
  pocket_diameter = max(holder_outer_size - 2 * holder_wall_thickness, 3);
  holder_center_offset = holder_outer_size / 2 + holder_gap / 2;

  module geometry() {
    if (is_undef(plate_color)) {
      cylinder(h = plate_thickness, r = plate_radius);
    } else {
      color(plate_color)
        cylinder(h = plate_thickness, r = plate_radius);
    }

    if (is_undef(holder_color)) {
      translate([-holder_center_offset, 0, plate_thickness])
        coal_holder_cell(
          pocket_diameter,
          holder_wall_thickness,
          holder_wall_height,
          holder_floor_thickness,
          holder_slot_width,
          holder_slot_height,
          holder_slot_bottom_offset,
          holder_slot_depth_extra
        );

      translate([holder_center_offset, 0, plate_thickness])
        coal_holder_cell(
          pocket_diameter,
          holder_wall_thickness,
          holder_wall_height,
          holder_floor_thickness,
          holder_slot_width,
          holder_slot_height,
          holder_slot_bottom_offset,
          holder_slot_depth_extra
        );
    } else {
      color(holder_color) {
        translate([-holder_center_offset, 0, plate_thickness])
          coal_holder_cell(
            pocket_diameter,
            holder_wall_thickness,
            holder_wall_height,
            holder_floor_thickness,
            holder_slot_width,
            holder_slot_height,
            holder_slot_bottom_offset,
            holder_slot_depth_extra
          );

        translate([holder_center_offset, 0, plate_thickness])
          coal_holder_cell(
            pocket_diameter,
            holder_wall_thickness,
            holder_wall_height,
            holder_floor_thickness,
            holder_slot_width,
            holder_slot_height,
            holder_slot_bottom_offset,
            holder_slot_depth_extra
          );
      }
    }
  }

  geometry();
}

module coal_plate_with_single_holder(
  plate_radius,
  plate_thickness = 2,
  desired_pocket_diameter = 12,
  holder_wall_thickness = 1.6,
  holder_wall_height = 14,
  holder_floor_thickness = 1.2,
  holder_slot_width = 4,
  holder_slot_height = 2,
  holder_slot_bottom_offset = 0.4,
  holder_slot_depth_extra = 0.6,
  plate_color = undef,
  holder_color = undef
) {
  holder_outer_size = max(min(desired_pocket_diameter + 2 * holder_wall_thickness, 2 * plate_radius), 6);
  pocket_diameter = max(holder_outer_size - 2 * holder_wall_thickness, 3);

  module geometry() {
    if (is_undef(plate_color)) {
      cylinder(h = plate_thickness, r = plate_radius);
    } else {
      color(plate_color)
        cylinder(h = plate_thickness, r = plate_radius);
    }

    if (is_undef(holder_color)) {
      translate([0, 0, plate_thickness])
        coal_holder_cell(
          pocket_diameter,
          holder_wall_thickness,
          holder_wall_height,
          holder_floor_thickness,
          holder_slot_width,
          holder_slot_height,
          holder_slot_bottom_offset,
          holder_slot_depth_extra
        );
    } else {
      color(holder_color)
        translate([0, 0, plate_thickness])
          coal_holder_cell(
            pocket_diameter,
            holder_wall_thickness,
            holder_wall_height,
            holder_floor_thickness,
            holder_slot_width,
            holder_slot_height,
            holder_slot_bottom_offset,
            holder_slot_depth_extra
          );
    }
  }

  geometry();
}
