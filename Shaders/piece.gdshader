shader_type canvas_item;
// 圆形形状
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 center = vec2(0.5, 0.5);
    float radius = 0.5;

	vec2 uv = UV - center;
    float distance = length(uv);

	if (distance > radius) {
        discard;
    }

    COLOR = texture(TEXTURE, UV);
}
