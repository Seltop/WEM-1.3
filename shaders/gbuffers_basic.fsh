#version 330 compatibility

in vec2 texcoord;
uniform sampler2D gtexture;

/* RENDERTARGETS: 1 */

layout(location = 0) out float entityMask;

void main(){
    if(texture(gtexture, texcoord).a < 0.01){
        discard;
    }
    entityMask = 0.0;
}