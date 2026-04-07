module rounded_square_2d(size, radius) {
    minkowski() {
        square([size - 2 * radius, size - 2 * radius], center = true);
        circle(r = radius);
    }
}
