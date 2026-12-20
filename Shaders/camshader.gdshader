
shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_nearest;

uniform float pixel_size : hint_range(1.0, 16.0) = 4.0;

uniform vec3 fog_color : source_color = vec3(0.65, 0.72, 0.78);
uniform float fog_strength : hint_range(0.0, 1.0) = 0.12;

// Screen-space fog gradient
uniform float fog_start : hint_range(0.0, 1.0) = 0.4;
uniform float fog_end : hint_range(0.0, 1.0) = 0.9;

void fragment() {
    vec2 screen_size = 1.0 / vec2(0.00073206, 0.00130208);

    // Pixelation
    vec2 pixel_uv = floor(SCREEN_UV * screen_size / pixel_size)
                  * pixel_size / screen_size;

    vec4 color = texture(SCREEN_TEXTURE, pixel_uv);

    // Subtle vertical fog gradient
    float fog = smoothstep(fog_start, fog_end, SCREEN_UV.y)
              * fog_strength;

    color.rgb = mix(color.rgb, fog_color, fog);

    COLOR = color;
}
