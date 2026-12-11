shader_type sky;

uniform sampler2D crater_panorama : source_color, filter_linear, repeat_enable;

void sky() {
	vec3 landscape = texture(crater_panorama, SKY_COORDS).rgb;
	float grey = dot(landscape, vec3(0.2126, 0.7152, 0.0722));
	vec3 lunar_ground = grey * vec3(0.80, 0.84, 0.91);
	vec3 black_sky = vec3(0.003, 0.004, 0.009);

	// Keep the crater terrain below the horizon and replace the pack's daytime sky.
	float ground = smoothstep(0.505, 0.512, SKY_COORDS.y);
	COLOR = mix(black_sky, lunar_ground, ground);
}
