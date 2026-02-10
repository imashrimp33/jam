extends CharacterBody2D
@onready var alerta1=$"../Navegacion/Mama/alerta"
var clickPosicion=Vector2()
var objetivoPosicion=Vector2()
enum {IDLE,MOVEMENT}
var state=IDLE
var newstate
@onready var alerta=$"../Fondo y objetos/Mueble1BajaV2/alerta"
@onready var alerta2=$"../Fondo y objetos/mesita de noche/alerta"
@onready var alerta3=$"../Navegacion/MesitaDeNochemama/alerta"
@onready var alerta4=$"../Estante mama/alerta"
@onready var navegacion:NavigationAgent2D= $NavigationAgent2D
@onready var sprite=$animatedsprite
@export var speed =250

func _ready() -> void:
	clickPosicion = position
func _physics_process(delta: float) -> void:
	match state:
		IDLE:
			pass
		MOVEMENT:
			movimiento()
		
	Update_animacion(newstate)
	navegar(delta)
	movimiento()


	
func movimiento():
	if Input.is_action_pressed("click izquierdo"):
		navegacion.target_position=get_global_mouse_position()
	
func Update_animacion(newstate):
	state=newstate
	match state:
		IDLE:
			sprite.play("idle")
		MOVEMENT:
			sprite.play("moverse")
		
func navegar(delta: float)-> void:
	if navegacion.is_navigation_finished():
		return
	var next_path_position: Vector2= navegacion.get_next_path_position()
	var new_velocity: Vector2=(global_position.direction_to(next_path_position)*speed)
	position += new_velocity * delta
	
	if(next_path_position.x > position.x ):
		sprite.flip_h=(true)
	if(next_path_position.x < position.x):
		sprite.flip_h=(false)
	if next_path_position:
		sprite.play("moverse")
	if navegacion.is_navigation_finished():
		sprite.play("idle")
	


func _on_areamueble_area_entered(area: Area2D) -> void:
	alerta.visible=true


func _on_areamueble_area_exited(area: Area2D) -> void:
	alerta.visible=false


func _on_areapuerta_2_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://escenas/escena1/escena_1.tscn")


func _on_areapuerta_2_area_exited(area: Area2D) -> void:
	pass


func _on_areamama_area_entered(area: Area2D) -> void:
	alerta1.visible=true


func _on_areamama_area_exited(area: Area2D) -> void:
	alerta1.visible=false


func _on_area_2d_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://escenas/escena2/escena_2.tscn")


func _on_areapuerta_2_1_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://escenas/escena3/escena_3.tscn")


func _on_areamesa_de_noche_area_entered(area: Area2D) -> void:
	alerta2.visible=true


func _on_areamesa_de_noche_area_exited(area: Area2D) -> void:
	alerta2.visible=false


func _on_areapuerta_1_area_entered(area: Area2D) -> void:
	get_tree().change_scene_to_file("res://escenas/escena2/escena_2.tscn")


func _on_areamesamama_area_entered(area: Area2D) -> void:
	alerta3.visible=true


func _on_areamesamama_area_exited(area: Area2D) -> void:
	alerta3.visible=false


func _on_areamueblemama_area_entered(area: Area2D) -> void:
	alerta4.visible=true


func _on_areamueblemama_area_exited(area: Area2D) -> void:
	alerta4.visible=false
