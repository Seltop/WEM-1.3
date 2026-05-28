#version 330 compatibility

#define SHOW_ENTITY // [On Off]
#define SHOW_ARMOR // [On Off]
#define SHOW_ITEMS // [On Off]
//#define COLOR_ARMOR // [On Off]

uniform int entityId;
uniform int currentRenderedItemId;
uniform sampler2D gtexture;

in vec2 texcoord;

/* RENDERTARGETS: 1 */

layout(location = 0) out vec4 entityMask;

void main(){
    vec4 tex = texture(gtexture, texcoord);
    if(entityId == 1 || tex.a < 0.01){
        discard;
    }

    ivec2 texSize = textureSize(gtexture, 0);
    float skinProbeAlpha = texelFetch(gtexture, max(texSize / 8, ivec2(0)), 0).a;
    bool skinLikeTexture = (texSize.x >= 64) && ((texSize.x == texSize.y) || (texSize.x == texSize.y * 2)) && (skinProbeAlpha > 0.999);
    bool blackShadowFallback = (tex.r + tex.g + tex.b < 0.02) && !skinLikeTexture;
    if(blackShadowFallback){
        discard;
    }

    entityMask = vec4(1.0);

    bool isArmor = (currentRenderedItemId >= 2 && currentRenderedItemId <= 6);

    #ifndef SHOW_ENTITY
        if(currentRenderedItemId == 0) entityMask = vec4(0.0);
    #endif

    #ifndef SHOW_ARMOR
        if(isArmor) entityMask = vec4(0.0);
    #endif

    #ifndef SHOW_ITEMS
        if(currentRenderedItemId != 0 && !isArmor) entityMask = vec4(0.0);
    #endif

    #ifdef COLOR_ARMOR
        if(isArmor){
            if(currentRenderedItemId == 2) entityMask = vec4(1.0, 0.0, 0.0, 1.0); // Helmets - Red
            if(currentRenderedItemId == 3) entityMask = vec4(0.0, 1.0, 0.0, 1.0); // Chestplates - Green
            if(currentRenderedItemId == 4) entityMask = vec4(0.0, 0.0, 1.0, 1.0); // Leggings - Blue
            if(currentRenderedItemId == 5) entityMask = vec4(1.0, 1.0, 0.0, 1.0); // Boots - Yellow
            if(currentRenderedItemId == 6) entityMask = vec4(1.0, 0.0, 1.0, 1.0); // Animal armor - Magenta
        }
    #endif
}
