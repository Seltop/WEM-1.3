#version 330 compatibility

in vec2 texcoord;
uniform sampler2D gtexture;
uniform int entityId;

/* RENDERTARGETS: 1 */

layout(location = 0) out vec4 entityMask;

void main(){
    if(texture(gtexture, texcoord).a < 0.01){
        discard;
    }
    // NPC Studio can submit prop geometry through fallback render layers. Its
    // compatibility hook keeps a positive entity ID active for those draws.
    entityMask = entityId >= 2 ? vec4(1.0) : vec4(0.0);
}
