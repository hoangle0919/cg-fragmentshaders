#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec4 color = texture(image, model_uv);

    // Quantize each channel to one of 5 levels: 0.0, 0.25, 0.5, 0.75, 1.0.
    // Multiplying by 4 turns [0,1] into [0,4], round() snaps to a whole step,
    // dividing by 4 puts it back - so smooth gradients collapse into flat
    // bands, which is what makes it read as a cartoon.
    vec3 toon_color = round(color.rgb * 4.0) / 4.0;

    FragColor = vec4(toon_color, color.a);
}
