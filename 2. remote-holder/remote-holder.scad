/* [Remote Dimensions] */
remote_width = 47.7;
remote_depth = 8;
remote_height = 150;

/* [Holder Settings] */
holder_height_ratio = 0.5;
clearance = 0.3;
wall_thickness = 2;
lip_width = 2;
corner_radius = 3;

/* [Hidden] */
$fn = 50;
epsilon = 0.01;

// Derived dimensions
half_wall_thickness = 0.5 * wall_thickness;

internal_width = remote_width + (2 * clearance);
external_width = internal_width + (2 * wall_thickness);

internal_depth = remote_depth + (2 * clearance);
external_depth = internal_depth + (2 * wall_thickness);

external_height = remote_height * holder_height_ratio;
internal_height = external_height - wall_thickness;

front_opening_width = internal_width - (2 * lip_width);
front_opening_height = internal_height - lip_width;

assert(remote_width > 0);
assert(remote_depth > 0);
assert(remote_height > 0);

assert(holder_height_ratio > 0 &&
       holder_height_ratio <= 1);

assert(clearance >= 0);
assert(wall_thickness > 0);
assert(lip_width > 0);

assert(front_opening_width > 0);
assert(front_opening_height > 0);

assert(corner_radius > 0 &&
       corner_radius <= min(external_width, external_depth) / 2);

assert(corner_radius * (1 - 1 / sqrt(2)) < wall_thickness,
       "External rounding intersects the internal cavity");

difference() {
    // External
    rounded_cube(
        external_width,
        external_depth,
        external_height,
        corner_radius
    );

    // Internal cavity
    translate([0, 0, half_wall_thickness + epsilon / 2])
        cube([internal_width,
              internal_depth,
              internal_height + epsilon],
              center = true);

    // Front opening
    translate([
        0,
        external_depth / 2 - half_wall_thickness,
        (wall_thickness + lip_width + epsilon) / 2
    ])
        cube([
            front_opening_width,
            wall_thickness + 2 * epsilon,
            front_opening_height + epsilon
        ], center = true);
}

module rounded_cube(width, depth, height, radius) {
    offset_x = width / 2 - radius;
    offset_y = depth / 2 - radius;

    hull() {
        for (x = [-offset_x, offset_x])
            for (y = [-offset_y, offset_y])
                translate([x, y, 0])
                    cylinder(
                        r = radius,
                        h = height,
                        center = true
                    );
    }
}