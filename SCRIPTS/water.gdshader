shader_type spatial;
render_mode blend_mix, cull_disabled;

uniform vec4 water_color : source_color = vec4(0.02, 0.12, 0.16, 0.10);
uniform float wave_strength = 0.035;
uniform float wave_speed = 1.2;

void vertex() {
	float wave1 = sin(VERTEX.x * 2.0 + TIME * wave_speed);
	float wave2 = sin(VERTEX.z * 2.5 + TIME * wave_speed * 0.8);
	
	VERTEX.y +=(wave1 + wave2) * wave_strength;
}

void fragment(){
	float ripple1 = sin(UV.x * 100.0 + TIME * 1.5);
	float ripple2 = cos(UV.y * 100.0 - TIME * 1.2);
	
	float variation = (ripple1 + ripple2) * 0.025;
	
	ALBEDO = water_color.rgb + vec3(variation);
	ALPHA = water_color.a;
	ROUGHNESS = 0.18;
	METALLIC = 0.0;
}