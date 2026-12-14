extends AudioStreamPlayer2D
@export var bpm = 180
var beat := 0.0

var notes = [
	[4,13, 15, 20, 25, 30, 31, 32, 33, 34, 35, 40],
	[7,10, 20, 21, 24, 25, 26, 37, 38],
	[8,9, 16, 18, 19, 23, 27, 29, 34, 38],
	[5,7, 10, 21, 27, 28, 31, 35, 38]
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	beat = get_playback_position() * bpm / 60
