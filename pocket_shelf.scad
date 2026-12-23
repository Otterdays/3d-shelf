// Pocket Shelf — a compact, support-free printed desk shelf.
// Units: millimeters. Print with the flat base on the build plate.

shelf_width = 120;
shelf_depth = 65;
base_thickness = 3.2;
wall_thickness = 2.4;
back_height = 18;
side_height = 12;
front_lip_height = 6;
corner_radius = 4;

module footprint() {
    offset(r = corner_radius)
        square([
            shelf_width - 2 * corner_radius,
            shelf_depth - 2 * corner_radius
        ], center = true);
}

module rail_y(y, top_height) {
    translate([0, 0, base_thickness])
        linear_extrude(height = top_height - base_thickness)
            intersection() {
                footprint();
                translate([0, y])
                    square([shelf_width + 1, wall_thickness], center = true);
            }
}

module rail_x(x, top_height) {
    translate([0, 0, base_thickness])
        linear_extrude(height = top_height - base_thickness)
            intersection() {
                footprint();
                translate([x, 0])
                    square([wall_thickness, shelf_depth + 1], center = true);
            }
}

color([0.22, 0.48, 0.72])
union() {
    linear_extrude(height = base_thickness)
        footprint();

    rail_y(shelf_depth / 2 - wall_thickness / 2, back_height);
    rail_x(-shelf_width / 2 + wall_thickness / 2, side_height);
    rail_x(shelf_width / 2 - wall_thickness / 2, side_height);
    rail_y(-shelf_depth / 2 + wall_thickness / 2, front_lip_height);
}
