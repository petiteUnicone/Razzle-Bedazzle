extends Node2D

# (position -> for example 1st coloumn)[beat time 1,beat time 2, beat time 3]
#var notes = $Conductor.notes

var score:= 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# judgement if the user pressed it and it gets removed
func _process(delta: float) -> void:
	queue_redraw()
	
	# judgement if the user pressed it and it gets removed
	for i in range(4):
		var lane = $Conductor.notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if note < $Conductor.beat -0.5:
				lane.pop_front()
			else:
				break

func _draw() -> void:
	# drawing board
	for i in range(5):
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100*i + 200, 720)
		draw_line(start, end, Color.WHITE)
		
	# displaying number at the bottom -> need to change into letters
		if i < 4:
			var lable_pos = Vector2(100 * (i +0.5) +200, 620 +30)
			draw_string(ThemeDB.fallback_font, lable_pos, str(i + 1), HORIZONTAL_ALIGNMENT_CENTER)
			
	# draw judge line
	var judge_start = Vector2(200, 620)
	var judge_end = Vector2(100*4 + 200,620)
	draw_line(judge_start, judge_end, Color.WHITE)
	
	#draw score
	draw_string(ThemeDB.fallback_font,Vector2(60,60), "Score: "+ str(score))
		
	# movement downwards
	for i in 4:
		for note in $Conductor.notes[i]:
			var y = 620 + 100 * ($Conductor.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.WHITE, 5)
			

# Called every frame. 'delta' is the elapsed time since the previous frame.

func _handle_lane_press(lane:int) -> void:
	var lane_notes = $Conductor.notes[lane]
	if lane_notes.is_empty():
		return
		
	var note = lane_notes[0]
	
	if abs($Conductor.beat - note) < 0.5:
		score += 1
		lane_notes.pop_front()

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		_handle_lane_press(0)
	elif event.is_action_pressed("2"):
		_handle_lane_press(1)
	elif event.is_action_pressed("3"):
		_handle_lane_press(2)
	elif event.is_action_pressed("4"):
		_handle_lane_press(3)
		
