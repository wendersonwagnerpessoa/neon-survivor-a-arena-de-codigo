shader_type canvas_item;

// ESTA LINHA É O SEGREDO NO GODOT 4: Ela habilita a captura do fundo da tela
uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;

uniform float blur_amount : hint_range(0.0, 5.0) = 2.5;

void fragment() {
    // Agora o Godot sabe exatamente o que é o screen_texture!
    COLOR = textureLod(screen_texture, SCREEN_UV, blur_amount);
}