shader_type canvas_item;

uniform vec2 texture_size;
uniform float radius;

void fragment() {
	vec4 o = COLOR;
	COLOR /= texture(TEXTURE,UV);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
