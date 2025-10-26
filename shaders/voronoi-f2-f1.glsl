#include "../node_modules/lygia/generative/random.glsl"

uniform vec2 u_resolution;

void main() {
    vec2 st = gl_FragCoord.xy/u_resolution.xy;
    st.x *= u_resolution.x/u_resolution.y;
    vec3 color = vec3(.0);

    // Scale
    st *= 3.;

    // Tile the space
    vec2 i_st = floor(st);
    vec2 f_st = fract(st);

    float m_dist = 1.;  // minimum distance
    float m_dist2 = 1.; // second minimum distance

    for (int y= -1; y <= 1; y++) {
        for (int x= -1; x <= 1; x++) {
            // Neighbor place in the grid
            vec2 neighbor = vec2(float(x),float(y));

            // Random position from current + neighbor place in the grid
            vec2 point = random2(i_st + neighbor);

			// Vector between the pixel and the point
            vec2 diff = neighbor + point - f_st;

            // Distance to the point
            float dist = length(diff);
            // Sort the distances
            if (dist < m_dist) {
                m_dist2 = m_dist;
                m_dist = dist;
            } else if (dist < m_dist2) {
                m_dist2 = dist;
            }
        }
    }

    color += (m_dist2 - m_dist);

    gl_FragColor = vec4(color,1.0);
}
