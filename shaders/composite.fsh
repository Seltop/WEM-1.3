#version 330 compatibility

uniform sampler2D colortex1;

// colortex1 defaults to a white clear value. It stores the entity mask in this
// pack, so clear it to black for pixels with no rendered geometry (such as the
// End and Nether skies).
const vec4 colortex1ClearColor = vec4(0.0, 0.0, 0.0, 0.0);

in vec2 texcoord;

/* RENDERTARGETS: 0 */

layout (location = 0) out vec4 color;

void main(){
    vec4 mask = texture(colortex1, texcoord);
    if(mask.a > 0.0 && (mask.r != mask.g || mask.r != mask.b)){
        color = vec4(mask.rgb, 1.0);
    } else {
        color = vec4(mask.r);
    }
}
