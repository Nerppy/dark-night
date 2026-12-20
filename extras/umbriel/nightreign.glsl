const float CENTER = 0.85;
const float EDGE = 0.55;
const float INNER = 0.30;
const float OUTER = 1.30;

vec4 backdrop(vec2 uv) {
  vec3 scene = umbriel_sample(uv).rgb;
  vec3 navy = vec3(0.063, 0.082, 0.145);
  float d = length((uv - 0.5) * 2.0);
  float tint = mix(CENTER, EDGE, smoothstep(INNER, OUTER, d));
  return vec4(mix(scene, navy, tint), 1.0);
}
