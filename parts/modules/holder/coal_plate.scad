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

module bayonet_counterpart_connector(
  target_outer_radius,
  lug_count = 3,
  lug_width = 4.6,
  lug_height = 1.2,
  lug_radial_depth = 1.3,
  lug_outer_margin = 0.35,
  lug_drop_below_bottom = 0,
  lug_mount_overlap = 0.02,
  connector_height = 7,
  connector_outer_radius = undef,
  connector_wall_thickness = 1.2,
  air_slot_count = 6,
  air_slot_width = 2.2,
  air_slot_height = 3.8,
  air_slot_bottom_offset = 1.0
) {
  safe_lug_count = max(floor(lug_count), 0);
  safe_lug_width = max(lug_width, 1.0);
  safe_lug_height = max(lug_height, 0.8);
  safe_lug_radial_depth = max(lug_radial_depth, 0.6);
  safe_lug_outer_margin = max(lug_outer_margin, 0.1);
  safe_connector_height = max(connector_height, safe_lug_height + 1.2);
  safe_lug_drop_below_bottom = max(lug_drop_below_bottom, 0);
  safe_lug_mount_overlap = min(max(lug_mount_overlap, 0), safe_lug_radial_depth - 0.1);
  safe_connector_wall_thickness = max(connector_wall_thickness, 0.8);
  auto_connector_outer_radius = max(target_outer_radius - safe_lug_outer_margin - safe_lug_radial_depth - 0.8, 2.8);
  safe_connector_outer_radius = is_undef(connector_outer_radius)
    ? auto_connector_outer_radius
    : max(connector_outer_radius, 2.8);
  lug_center_r = safe_connector_outer_radius + safe_lug_radial_depth / 2 - safe_lug_mount_overlap;
  lug_center_z = -safe_connector_height - safe_lug_height / 2 - safe_lug_drop_below_bottom;
  connector_inner_radius = max(safe_connector_outer_radius - safe_connector_wall_thickness, 1.2);
  safe_air_slot_count = max(floor(air_slot_count), 0);
  safe_air_slot_width = min(max(air_slot_width, 0.8), 2 * safe_connector_outer_radius - 0.8);
  safe_air_slot_height = min(max(air_slot_height, 1.0), safe_connector_height - 0.8);
  safe_air_slot_z = min(max(air_slot_bottom_offset, 0), safe_connector_height - safe_air_slot_height - 0.2);
  air_slot_depth = 2 * safe_connector_outer_radius + 0.6;

  difference() {
    union() {
      difference() {
        translate([0, 0, -safe_connector_height])
          cylinder(h = safe_connector_height, r = safe_connector_outer_radius);

        translate([0, 0, -safe_connector_height - 0.2])
          cylinder(h = safe_connector_height + 0.4, r = connector_inner_radius);
      }

      if (safe_lug_count > 0) {
        for (i = [0:safe_lug_count - 1]) {
          rotate([0, 0, i * 360 / safe_lug_count])
            translate([lug_center_r, 0, lug_center_z])
              cube([safe_lug_radial_depth, safe_lug_width, safe_lug_height], center = true);
        }
      }
    }

    if (safe_air_slot_count > 0) {
      for (i = [0:safe_air_slot_count - 1]) {
        rotate([0, 0, i * 360 / safe_air_slot_count])
          translate([-air_slot_depth / 2, -safe_air_slot_width / 2, -safe_connector_height + safe_air_slot_z])
            cube([air_slot_depth, safe_air_slot_width, safe_air_slot_height]);
      }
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
  bayonet_enabled = false,
  bayonet_target_outer_radius = undef,
  bayonet_lug_count = 3,
  bayonet_lug_width = 4.6,
  bayonet_lug_height = 1.2,
  bayonet_lug_radial_depth = 1.3,
  bayonet_lug_outer_margin = 0.35,
  bayonet_lug_drop_below_bottom = 0,
  bayonet_lug_mount_overlap = 0.6,
  bayonet_connector_height = 7,
  bayonet_connector_outer_radius = undef,
  bayonet_connector_wall_thickness = 1.2,
  bayonet_air_slot_count = 6,
  bayonet_air_slot_width = 2.2,
  bayonet_air_slot_height = 3.8,
  bayonet_air_slot_bottom_offset = 1.0,
  plate_color = undef,
  holder_color = undef
) {
  holder_outer_size = max(min(desired_pocket_diameter + 2 * holder_wall_thickness, 2 * plate_radius), 6);
  pocket_diameter = max(holder_outer_size - 2 * holder_wall_thickness, 3);
  resolved_bayonet_target_outer_radius = is_undef(bayonet_target_outer_radius)
    ? plate_radius
    : bayonet_target_outer_radius;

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

      if (bayonet_enabled) {
        bayonet_counterpart_connector(
          resolved_bayonet_target_outer_radius,
          bayonet_lug_count,
          bayonet_lug_width,
          bayonet_lug_height,
          bayonet_lug_radial_depth,
          bayonet_lug_outer_margin,
          bayonet_lug_drop_below_bottom,
          bayonet_lug_mount_overlap,
          bayonet_connector_height,
          bayonet_connector_outer_radius,
          bayonet_connector_wall_thickness,
          bayonet_air_slot_count,
          bayonet_air_slot_width,
          bayonet_air_slot_height,
          bayonet_air_slot_bottom_offset
        );
      }
    } else {
      color(holder_color)
        union() {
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

          if (bayonet_enabled) {
            bayonet_counterpart_connector(
              resolved_bayonet_target_outer_radius,
              bayonet_lug_count,
              bayonet_lug_width,
              bayonet_lug_height,
              bayonet_lug_radial_depth,
              bayonet_lug_outer_margin,
              bayonet_lug_drop_below_bottom,
              bayonet_lug_mount_overlap,
              bayonet_connector_height,
              bayonet_connector_outer_radius,
              bayonet_connector_wall_thickness,
              bayonet_air_slot_count,
              bayonet_air_slot_width,
              bayonet_air_slot_height,
              bayonet_air_slot_bottom_offset
            );
          }
        }
    }
  }

  geometry();
}
