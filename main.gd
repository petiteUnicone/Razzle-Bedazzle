extends Node2D

# (position -> for example 1st coloumn)[beat time 1,beat time 2, beat time 3]
var notes = [
	[2,3],
	[5,10],
	[6,8],
	[3,7]
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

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
	
	# movement downwards
	for i in 4:
		for note in notes[i]:
			var y = 620 + 100 * ($Conductor.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.WHITE, 5)
			

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
