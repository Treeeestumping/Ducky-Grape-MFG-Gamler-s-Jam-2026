shader_type canvas_item;
uniform float speed_x = 1.0;
uniform float speed_y = 1.0;

void vertex() {
	// Called for every vertex the material is visible on.
	UV.x += TIME * speed_x;
	UV.y += TIME * speed_y;
}
