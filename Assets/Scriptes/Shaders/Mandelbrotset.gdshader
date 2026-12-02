shader_type canvas_item;

uniform vec2 size = vec2(1152, 648);
uniform vec2 position = vec2(576, 324);
uniform float scale = 2;

vec2 SquareComplex(vec2 comp)
{
	vec2 res = vec2((comp.x * comp.x - comp.y * comp.y), 2.0 * comp.x * comp.y);
	return res;
}

vec2 Screen2Complex(vec2 coordinate)
{
	vec2 center = size / size.y;
	coordinate = coordinate / size.y;
	coordinate = coordinate * scale;
	coordinate = coordinate - center;
	return coordinate;
}

float Distance(vec2 vector1, vec2 vector2)
{
	return sqrt(pow(vector1.x - vector2.x, 2) + pow(vector1.y - vector2.y, 2));
}

void fragment() 
{
	vec2 temp = UV;
	temp = vec2(temp.x * size.x, temp.y * size.y);
	temp = Screen2Complex(temp);
	if(Distance(temp, Screen2Complex(position)) > 1.0)
	{
		COLOR.rgb = vec3(1, 1, 1);
	}
	else
	{
		COLOR.rgb = vec3(0, 0, 0);
	}
	//COLOR.r = distance(temp, Screen2Complex(position)) / 10.0;
	//COLOR.rgb = vec3(temp.x, temp.y, distance(temp, Screen2Complex(position)));
	//COLOR.rgb = vec3(Screen2Complex(position).x, Screen2Complex(position).y * 10000.0, 0);
}