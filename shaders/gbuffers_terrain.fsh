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

    // PropNPC structures use block cutout/terrain render layers while Iris
    // keeps the NPC Studio entity ID active. World terrain has entityId 0.
    entityMask = entityId >= 2 ? vec4(1.0) : vec4(0.0);
}
