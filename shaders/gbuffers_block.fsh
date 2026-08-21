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
    // Frozen NPC Studio entities render during the block-entity phase, but
    // retain their entity context. Keep ordinary block entities black.
    entityMask = entityId >= 2 ? vec4(1.0) : vec4(0.0);
}
