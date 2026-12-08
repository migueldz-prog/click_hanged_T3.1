extends RigidBody2D

signal pulsada(character)   #pulsada es la señal que puede mandar
var character := "A"

func _ready() -> void: #escribe la letra en el texto
	add_to_group("letters")
	$Label.text = character


#raton interactua con la letra --> funcion 
func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		pulsada.emit(character) #da la señal y se borra la letra
		queue_free()


func _physics_process(_delta: float) -> void:
	#por debajo de la pantalla --> se borra (>720->x)
	if position.y > 800.0 and linear_velocity.y > 0.0:
		queue_free()
