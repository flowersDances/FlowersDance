// simple_colorrect_glow.gdshader
shader_type canvas_item;

uniform float strength : hint_range(0.0, 2.0) = 0.8;
uniform vec4 glow_color : source_color = vec4(1.0, 0.8, 0.2, 1.0);
uniform bool active = false;

void fragment() {
	// 是否激活高亮
	
	if(!active){
		COLOR = vec4(0.0);
		discard;
	}
		
    // 计算从中心到边缘的距离
    vec2 center = vec2(0.5, 0.5);
    float dist = length(UV - center);
    
    // 创建向外扩散的发光效果
    float alpha = smoothstep(0.5, 0.1, dist) * strength;
    COLOR = glow_color * alpha;
}