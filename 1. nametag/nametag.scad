$fn = 100;

// Export configuration
part = "all"; // [all, base, design]

// Plate configuration
plate_border_radius = 3;
plate_x = 60 - (2 * plate_border_radius);
plate_y = 15 - (2 * plate_border_radius);
plate_z = 2.4;

// Hole configuration
hole_x_position = -(plate_x / 2) + 2;
hole_radius = 2.2;

// Logo configuration
logo_x_position = hole_x_position + hole_radius + 6;
logo_size = 6;
logo_path = "plane.svg";

// Text configuration
text_x_position = hole_x_position + hole_radius + 12;
text_label = "darrenlee";
text_size = 6;
text_font = "Liberation Sans:style=Bold";

// Raised design configuration
design_z = 0.4;


// Base plate
module base_plate() {
    difference() {
        // Rounded plate
        linear_extrude(height = plate_z)
            offset(r = plate_border_radius)
                square([plate_x, plate_y], center = true);

        // Keyring hole
        translate([hole_x_position, 0, -1])
            cylinder(
                h = plate_z + 2,
                r = hole_radius
            );
    }
}


// Logo
module logo() {
    translate([logo_x_position, 0, plate_z])
        linear_extrude(height = design_z)
            resize([0, logo_size, 0], auto = true)
                import(logo_path, center = true);
}


// Text
module label() {
    translate([text_x_position, 0, plate_z])
        linear_extrude(height = design_z)
            text(
                text = text_label,
                size = text_size,
                font = text_font,
                halign = "left",
                valign = "center"
            );
}


// Combined logo and text
module design() {
    union() {
        logo();
        label();
    }
}


// Output
if (part == "all" || part == "base")
    color("Green")
        base_plate();

if (part == "all" || part == "design")
    color("White")
        design();