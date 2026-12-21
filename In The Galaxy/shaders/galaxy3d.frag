#pragma header
varying vec2 gxScreenCoord;
uniform vec2 uSize;
uniform vec2 uGame;
uniform vec2 uMargin;
uniform float uZoom;
uniform vec3 uHr0;
uniform vec3 uHr1;
uniform vec3 uHr2;
vec4 gxTex(vec2 t, vec2 uvScale)
{
	if (t.x < 0.0 || t.y < 0.0 || t.x > uSize.x || t.y > uSize.y)
		return vec4(0.0, 0.0, 0.0, 0.0);
	return texture2D(bitmap, (t / uSize) * uvScale);
}

void main(void)
{
	vec2 uvScale = openfl_TextureCoordv / max(gxScreenCoord, vec2(0.000001, 0.000001));
	vec2 p = gxScreenCoord * uSize - uMargin;

	p = uGame * 0.5 + (p - uGame * 0.5) / max(uZoom, 0.01);
	vec3 h = vec3(p, 1.0);
	float qx = dot(uHr0, h);
	float qy = dot(uHr1, h);
	float qz = dot(uHr2, h);
	if (qz <= 0.000001)
	{
		gl_FragColor = vec4(0.0, 0.0, 0.0, 0.0);
		return;
	}

	gl_FragColor = gxTex(vec2(qx, qy) / qz + uMargin, uvScale);
}
