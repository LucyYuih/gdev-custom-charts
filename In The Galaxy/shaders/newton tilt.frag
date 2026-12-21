#pragma header
varying vec2 nwtScreenCoord;
uniform vec2 uSize;
uniform vec2 uGame;
uniform vec2 uMargin;
uniform float uAngle;
uniform float uPivotY;
uniform float uPlaneZ;
uniform float uZoom;

const float worldScale = 0.7;
const float focalLength = 200.0;
const float planeZ0 = 285.71428571428572;

vec4 nwtTex(vec2 t, vec2 uvScale)
{
	if (t.x < 0.0 || t.y < 0.0 || t.x > uSize.x || t.y > uSize.y)
		return vec4(0.0, 0.0, 0.0, 0.0);
	return texture2D(bitmap, (t / uSize) * uvScale);
}

void main(void)
{
	vec2 uvScale = openfl_TextureCoordv / max(nwtScreenCoord, vec2(0.000001, 0.000001));

	vec2 p = nwtScreenCoord * uSize - uMargin;

	p = uGame * 0.5 + (p - uGame * 0.5) / max(uZoom, 0.01);

	float a = radians(uAngle);
	float ca = cos(a);
	float sa = sin(a);
	float cx = uGame.x * 0.5;
	float cy = uGame.y * 0.5;
	float gapz = planeZ0 - uPlaneZ;
	float u = (p.y - cy) / focalLength;
	float den = ca - u * sa;
	if (abs(den) < 0.0001)
	{
		gl_FragColor = vec4(0.0, 0.0, 0.0, 0.0);
		return;
	}
	float gapy = ((uPivotY - cy) + sa * gapz + u * (ca * gapz - planeZ0)) / den;
	float nz = planeZ0 - sa * gapy - ca * gapz;
	if (nz <= 1.0)
	{
		gl_FragColor = vec4(0.0, 0.0, 0.0, 0.0);
		return;
	}
	float nx = cx + (p.x - cx) * nz / focalLength;
	float wy = uPivotY - gapy;
	p = vec2(cx + (nx - cx) * worldScale, cy + (wy - cy) * worldScale);

	gl_FragColor = nwtTex(p + uMargin, uvScale);
}
