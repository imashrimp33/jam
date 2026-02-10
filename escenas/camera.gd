extends Camera2D
@export var target: Node2D
#@onready var musicadefondo=$AudioStreamPlayer2D
@export_range(0.0,1.0) var smooth: float= 0.1

func _physics_process(delta: float) -> void:
	if target:
		var target_position=Vector2(target.global_position.x,global_position.y)
		global_position= global_position.lerp(target_position,smooth)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#musicadefondo.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
