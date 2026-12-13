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
    // Same polar setup as the fish eye filter: put the texture coordinate in
    // the range [-1.0, 1.0] so the center of the image is the origin
    vec2 centered_uv = (model_uv * 2.0) - 1.0;

    // Convert to polar coordinates
    float theta = atan(centered_uv.y, centered_uv.x);
    float radius = length(centered_uv);

    // Twist the angle instead of the radius. (1.0 - radius) makes the rotation
    // strongest at the center and zero at radius 1.0, so the image winds up
    // around the middle while the outer edge stays put. sin(time) winds it one
    // way and then back, which is what makes it spin.
    float twist = (1.0 - radius) * 3.0 * sin(time * 1.5);
    theta = theta + twist;

    // Back to Cartesian - radius is unchanged, so only the angle moved
    vec2 swirl_uv = vec2(radius * cos(theta), radius * sin(theta));

    // Return to the [0.0, 1.0] range the texture lookup expects
    vec2 final_uv = 0.5 * (swirl_uv + 1.0);

    FragColor = texture(image, final_uv);
}
