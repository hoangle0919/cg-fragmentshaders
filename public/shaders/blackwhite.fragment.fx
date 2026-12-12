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

    // Luminance: the eye is most sensitive to green, least to blue, so the
    // three channels are weighted rather than averaged.
    //   L = 0.299 * R + 0.587 * G + 0.114 * B
    float luminance = (0.299 * color.r) + (0.587 * color.g) + (0.114 * color.b);

    // Assigning luminance to all three components makes the pixel gray
    FragColor = vec4(luminance, luminance, luminance, color.a);
}
