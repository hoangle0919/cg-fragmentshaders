#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;

// Output
out vec4 FragColor;

void main() {
    // Put the texture coordinate in the range [-1.0, 1.0] so the ripple
    // radiates from the center of the image
    vec2 centered_uv = (model_uv * 2.0) - 1.0;

    // Distance from the center - this is what the wave travels along
    float radius = length(centered_uv);

    // sin(radius * 30.0 - time * 5.0) is a wave in space (30.0 sets how many
    // rings fit on screen) that slides outward as time grows (5.0 is speed).
    // Dividing by 60.0 keeps the displacement small enough to read as a
    // distortion rather than a smear.
    vec2 uv_offset = centered_uv * (sin((radius * 30.0) - (time * 5.0)) + 0.5) / 60.0;

    // Nudge the lookup along the direction away from center
    vec2 final_uv = model_uv + uv_offset;

    FragColor = texture(image, final_uv);
}
