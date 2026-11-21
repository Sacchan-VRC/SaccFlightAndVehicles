Shader "SaccFlight/HUDStencil"
{
    Properties
    {
		[HDR] _Color ("Tint", Color) = (1,1,1,1)
		_Brightness("Brightness", Range(0,1)) = 1
		_Stencil ("Stencil Reference Value", Integer) = 1
    	[Enum(UnityEngine.Rendering.CompareFunction)] _StencilComp ("Stencil Comparison", int) = 3
		_StencilReadMask ("Stencil Read Mask", int) = 255
		_StencilWriteMask ("Stencil Write Mask", int) = 255
		[Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull Mode", int) = 2
		[ToggleUI] _ZWrite("ZWrite", Int) = 0
		[Enum(UnityEngine.Rendering.CompareFunction)] _ZTest("ZTest", Int) = 0
    }

    SubShader
    {
		Tags
		{ 
			"Queue"="Transparent+2000" 
			"IgnoreProjector"="True" 
			"RenderType"="Transparent"
			"CanUseSpriteAtlas"="True"
		}

        Stencil
        {
            Ref [_Stencil]
            Comp [_StencilComp]
            WriteMask [_StencilWriteMask]
			ReadMask [_StencilReadMask]
        }

    	Cull [_Cull]
        Lighting Off
        ZWrite [_ZWrite]
        ZTest [_ZTest]
        Blend SrcAlpha One

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                return o;
            }

            fixed4 _Color;
            float _Brightness;

            fixed4 frag (v2f i) : SV_Target
            {
                return _Color * _Brightness;
            }
            ENDCG
        }
    }
}
