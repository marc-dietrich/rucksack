module holder(width, depth, hgt, holder_color = undef) {
    if (is_undef(holder_color)) {
        cube([width, depth, hgt], center = true);
    } else {
        color(holder_color)
            cube([width, depth, hgt], center = true);
    }
}
