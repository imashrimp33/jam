extends Area2D

@onready var alerta=$"../alerta"
@onready var mueble=$"."

func _on_area_2d_area_entered(area: Area2D) -> void:
	
	alerta.visible=true


func _on_area_2d_area_exited(area: Area2D) -> void:
	alerta.visible=false
