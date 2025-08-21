shader_type canvas_item;

uniform vec2 texture_size;
uniform float radius;

bool check(vec2 texCoord){
	vec2 pos = vec2(texCoord.x * texture_size.x, (1.0-texCoord.y) * texture_size.y);
	if(pow(pos.x - texture_size.x * 0.5,2.0) + pow(pos.y - texture_size.y * 0.5,2.0) <= pow(radius,2.0)){
		return true;
	}
	return false;
}

void fragment() {
	vec4 o = COLOR;
	//vec4 o = texture(TEXTURE,UV);
	// Called for every pixel the material is visible on.
	if(!check(UV)){
		o *= vec4(0,0,0,0);
	}
	COLOR = o;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
