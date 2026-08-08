#version 450

layout(binding = 0) uniform UBO {
    vec2 ScreenSize;
};

layout(binding = 1) uniform sampler2D Sampler0; // scene
layout(binding = 2) uniform sampler2D Sampler1; // depthtex
layout(binding = 3) uniform sampler2D Sampler2; // shadowtex0
layout(binding = 4) uniform sampler2D Sampler3; // shadowtex1
layout(binding = 5) uniform sampler2D Sampler4; // shadowtex2

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

const vec3 EDGE_COLOR = vec3(0.0, 1.0, 0.0);
const float EDGE_THRESHOLD_LOW = 0.0008;
const float EDGE_THRESHOLD_HIGH = 0.0024;

const float THUMB_SIZE = 0.16;
const float THUMB_MARGIN = 0.012;

vec3 depthGradient(float d) {
    vec3 near = vec3(1.0, 0.15, 0.05);
    vec3 mid  = vec3(0.1, 1.0, 0.2);
    vec3 far  = vec3(0.1, 0.25, 1.0);
    return d < 0.5 ? mix(near, mid, d * 2.0) : mix(mid, far, d * 2.0 - 1.0);
}

void main() {
    vec3 color = texture(Sampler0, texCoord).rgb;

    vec2 texel = 1.0 / max(ScreenSize, vec2(1.0));

    float dC = texture(Sampler1, texCoord).r;
    float dX = texture(Sampler1, texCoord + vec2(texel.x, 0.0)).r;
    float dY = texture(Sampler1, texCoord + vec2(0.0, texel.y)).r;

    float edge = abs(dC - dX) + abs(dC - dY);
    float edgeMask = smoothstep(EDGE_THRESHOLD_LOW, EDGE_THRESHOLD_HIGH, edge);

    color = mix(color, EDGE_COLOR, edgeMask);

    float aspect = ScreenSize.y > 0.0 ? ScreenSize.x / ScreenSize.y : 1.0;
    float thumbW = THUMB_SIZE / max(aspect, 0.0001);

    for (int i = 0; i < 3; ++i) {
        float top = THUMB_MARGIN + float(i) * (THUMB_SIZE + THUMB_MARGIN);
        vec2 local = (texCoord - vec2(THUMB_MARGIN, top)) / vec2(thumbW, THUMB_SIZE);

        if (local.x >= 0.0 && local.x <= 1.0 && local.y >= 0.0 && local.y <= 1.0) {
            float sd = i == 0 ? texture(Sampler2, local).r
                     : i == 1 ? texture(Sampler3, local).r
                               : texture(Sampler4, local).r;

            color = depthGradient(sd);
        }
    }

    fragColor = vec4(color, 1.0);
}
