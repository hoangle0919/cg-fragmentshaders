#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Put the texture coordinate in the range [-1.0, 1.0] so the center of the
    // image is the origin - the distortion has to be measured from the middle
    vec2 centered_uv = (model_uv * 2.0) - 1.0;

    // Describe that point in polar coordinates instead of cartesian
    float theta = atan(centered_uv.y, centered_uv.x);
    float radius = pow(length(centered_uv), 1.5);

    // Raising the radius to 1.5 pushes points away from the center more the
    // further out they already are - that uneven push IS the barrel distortion
    vec2 fisheye_uv = vec2(radius * cos(theta), radius * sin(theta));

    // Back to the range [0.0, 1.0] so it can index the texture
    vec2 final_uv = 0.5 * (fisheye_uv + 1.0);

    FragColor = texture(image, final_uv);
}
