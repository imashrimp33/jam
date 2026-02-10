extends Area2D

@onready var alerta=$"../alerta"


func _on_area_2d_area_entered(area: Area2D) -> void:
	alerta.visible=true
	get_tree().change_scene_to_file("res://escenas/escena_2.tscn")
	
	


func _on_area_2d_area_exited(area: Area2D) -> void:
	alerta.visible=false
