include <config/brennkammer_params.scad>

use <modules/chamber/chamber.scad>
use <modules/insulation/insulation_layers.scad>
use <modules/mesh/mesh_plate.scad>
use <modules/thread/thread_cutout.scad>

module frame_centered() {
  difference() {
    chamber(outer_size, height, wall_thickness, corner_radius, chamber_color);
    thread_cutout(thread_diameter, thread_depth, height / 2 - thread_depth / 2);
    thread_cutout(thread_diameter, thread_depth, -height / 2 + thread_depth / 2);
  }
}

module mesh_plates_centered() {
  plate_size = outer_size - 2 * (wall_thickness + mesh_offset_from_wall);
  plate_corner_radius = max(corner_radius - wall_thickness - mesh_offset_from_wall, 0.5);
  plate_positions = [
    -height / 2,
    -height / 2 + mesh_inner_offset,
    height / 2 - mesh_inner_offset,
    height / 2,
  ];

  for (plate_z = plate_positions) {
    translate([0, 0, plate_z])
      mesh_plate(
        plate_size,
        plate_corner_radius,
        mesh_thickness,
        mesh_mode,
        mesh_pattern_pitch,
        mesh_hole_diameter,
        mesh_color
      );
  }
}

module insulation_layers_centered() {
  if (show_insulation_frame) {
    insulation_metal_frame(
      outer_size,
      corner_radius,
      height,
      insulation_frame_gap,
      insulation_frame_wall_thickness,
      insulation_frame_color
    );
  }

  if (show_insulation_shell) {
    insulation_shell(
      outer_size,
      corner_radius,
      height,
      insulation_frame_gap,
      insulation_frame_wall_thickness,
      insulation_shell_gap,
      insulation_shell_thickness,
      insulation_shell_color
    );
  }
}

module assembly_centered() {
  frame_centered();
  mesh_plates_centered();
  insulation_layers_centered();
}

function insulation_frame_outer_size() =
  outer_size + 2 * (insulation_frame_gap + insulation_frame_wall_thickness);

function insulation_shell_outer_size() =
  outer_size + 2 * (
    insulation_frame_gap +
    insulation_frame_wall_thickness +
    insulation_shell_gap +
    insulation_shell_thickness
  );

function assembly_outer_size() =
  max(
    outer_size,
    max(
      show_insulation_frame ? insulation_frame_outer_size() : outer_size,
      show_insulation_shell ? insulation_shell_outer_size() : outer_size
    )
  );

chimney_cutout_radius = 8;
chimney_cutout_height = assembly_outer_size() / 2;

central_chamber_cutout_height = assembly_outer_size() / 2;

insulation_outer_cutout_radius = 6;
insulation_outer_cutout_height = assembly_outer_size() / 2;

function insulation_outer_cutout_offset() =
  show_insulation_shell
    ? (insulation_shell_outer_size() / 2 - insulation_shell_thickness / 2)
    : (show_insulation_frame
      ? (insulation_frame_outer_size() / 2 - insulation_frame_wall_thickness / 2)
      : (outer_size / 2 - wall_thickness / 2));

module ventilation_cutouts() {
  eps = 0.2;
  total_height = assembly_outer_size();

  translate([0, 0, total_height - chimney_cutout_height])
    cylinder(h = chimney_cutout_height + eps, r = chimney_cutout_radius);

  translate([0, 0, insulation_shell_thickness+ insulation_frame_wall_thickness])
    cylinder(h = central_chamber_cutout_height + eps, r = central_chamber_cutout_radius);
  
  cylinder(h = central_chamber_cutout_height, r = central_chamber_cutout_radius/2);
}

module assembly_on_xy_plane(plane = opening_plane) {
  translate([0, 0, assembly_outer_size() / 2]) {
    if (plane == "yz") {
      rotate([0, 90, 0])
        assembly_centered();
    } else {
      rotate([90, 0, 0])
        assembly_centered();
    }
  }
}

difference() {
  assembly_on_xy_plane();
  ventilation_cutouts();
}
 