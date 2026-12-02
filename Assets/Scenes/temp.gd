extends ColorRect

var size1 := Vector2(1152, 648);
var position1 := Vector2(576, 324);
var scale1 : float = 2 ;

func Screen2Complex(coordinate) -> Vector2:
	var center = size1 / size1.y;
	coordinate = coordinate / size1.y;
	coordinate = coordinate * scale1;
	coordinate = coordinate - center;
	#coordinate = Vector2(coordinate.x, -coordinate.y)
	return coordinate;

func Distance(c1, c2) -> float:
	return sqrt((c1.x - c2.x) * (c1.x - c2.x) + (c1.y - c2.y) * (c1.y - c2.y));

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var temp1 = Screen2Complex(position1);
	var temp2 = Screen2Complex(size);
	print(temp1);
	print(temp2);
	print(Distance(temp1, temp2));
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("MouseButton")):
		var temp = Screen2Complex(get_local_mouse_position());
		print(Distance(temp, Screen2Complex(position1)));
		
	pass
