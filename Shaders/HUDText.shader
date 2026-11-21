Shader "SaccFlight/HUDText"
{
	Properties
	{
		[HDR] _Color ("Tint", Color) = (1,1,1,1)
		_Brightness("Brightness", Range(0,1)) = 1
		_Stencil ("Stencil Reference Value", Integer) = 1
    	[Enum(UnityEngine.Rendering.CompareFunction)] _StencilComp ("Stencil Comparison", int) = 1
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
			WriteMask [_StencilWriteMask]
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
			#pragma target 2.0

			#include "UnityCG.cginc"
			#include "UnityUI.cginc"


			struct appdata_t
			{
				float4 vertex   : POSITION;
				float4 color    : COLOR;
				float2 texcoord : TEXCOORD0;
			};

			struct v2f
			{
				float4 vertex   : SV_POSITION;
				fixed4 color    : COLOR;
				float2 texcoord  : TEXCOORD0;
				float4 worldPosition : TEXCOORD1;
			};
			
			fixed4 _Color;
			fixed4 _TextureSampleAdd;
			float4 _ClipRect;
			float _Brightness;

			v2f vert(appdata_t IN)
			{
				v2f OUT;
				OUT.worldPosition = IN.vertex;
				OUT.vertex = UnityObjectToClipPos(OUT.worldPosition);

				OUT.texcoord = IN.texcoord;
				
				OUT.color = IN.color * _Color;
				return OUT;
			}

			sampler2D _MainTex;

			fixed4 frag(v2f IN) : SV_Target
			{
				return (tex2D(_MainTex, IN.texcoord) + _TextureSampleAdd) * IN.color * _Brightness;
			}
			ENDCG
		}
	}
}