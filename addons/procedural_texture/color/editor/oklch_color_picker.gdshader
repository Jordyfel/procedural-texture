shader_type canvas_item;
render_mode blend_premul_alpha;

#include "../oklab.gdshaderinc"
#include "../oklch.gdshaderinc"

uniform vec4 oklch_color;

vec3 linear_to_srgb(vec3 color) {
	const vec3 a = vec3(0.055f);
	return mix((vec3(1.0f) + a) * pow(color.rgb, vec3(1.0f / 2.4f)) - a, 12.92f * color.rgb,
			lessThan(color.rgb, vec3(0.0031308f)));
}

void fragment() {
	vec4 color = oklch_color;

	color.rgb = oklab_to_linear(color.rgb);
	color.rgb = max(color.rgb, vec3(0.0));
	color.rgb = linear_to_srgb(color.rgb);

	COLOR = color;
}
