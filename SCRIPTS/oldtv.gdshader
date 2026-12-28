shader_type spatial;
render_mode unshaded;

uniform float noise_strength = 0.18;
uniform float flicker_speed = 12.0;

float random(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void fragment() {
    vec2 uv = UV;

    float noise = random(
        floor(uv * vec2(350.0, 220.0)) +
        floor(TIME * flicker_speed)
    );

    float lines = step(
        0.96,
        random(vec2(floor(uv.y * 180.0), TIME))
    );

    float static_value = noise * noise_strength + lines * 0.12;

    ALBEDO = vec3(0.008) + vec3(static_value);
}