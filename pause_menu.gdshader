shader_type canvas_item;
uniform sampler2D SCREEN_TEXTURE: hint_screen_texture, filter_linear_mipmap

uniform float lod: hint_range(0.0, 5) = 0.0;

void fragment(){
	vec4 color =  teaxture(SCREEN_TEXTURE, SCREW_UV, lod);
	Color = color

}