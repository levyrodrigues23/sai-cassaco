shader_type canvas_item;

uniform vec2 posicao_luz;
uniform float raio = 40.0;
uniform float borda = 14.0;
uniform float altura = 10.0;
uniform vec4 cor_noite : source_color = vec4(0.02, 0.02, 0.08, 0.85);
uniform vec4 cor_chama : source_color = vec4(1.0, 0.62, 0.25, 0.1);

void fragment() {
	if (posicao_luz == vec2(0.0)) {
		discard;
	}
	vec2 pixel = SCREEN_UV * vec2(320.0, 180.0);
	vec2 centro = posicao_luz - vec2(0.0, altura);
	float tremido = sin(TIME * 12.0) * 1.0 + sin(TIME * 29.0) * 0.6;
	float d = distance(pixel, centro);
	float escuro = smoothstep(raio - borda + tremido, raio + tremido, d);
	COLOR = mix(cor_chama, cor_noite, escuro);
}
