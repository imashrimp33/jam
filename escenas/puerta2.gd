extends Area2D

@onready var alerta=$"../alerta"


func _on_area_2d_area_entered(area: Area2D) -> void:
	
	get_tree().change_scene_to_file("res://escenas/escena_3.tscn")
	
	


func _on_area_2d_area_exited(area: Area2D) -> void:
	pass
