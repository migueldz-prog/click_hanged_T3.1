extends Node2D
# El dibujo del ahorcado. Se pinta con lineas, no necesita imagenes.
# Cada fallo anade una parte del muñeco.

var errors := 0   # fallos actuales (los manda main.gd)


# main.gd llama a esta funcion cuando cambian los fallos
func actualizar_fallos(n: int) -> void:
	errors = n
	queue_redraw()   # le dice a Godot que vuelva a llamar a _draw()

# cambiar fondo->proyecto->conf proyect->general->renderizado->entorno

# Godot llama a _draw() para pintar el nodo
func _draw() -> void:
	# la horca (siempre se ve)
	draw_line(Vector2(0, 190), Vector2(120, 190), Color.WHITE, 5.0)   # suelo
	draw_line(Vector2(30, 190), Vector2(30, 10), Color.WHITE, 5.0)    # palo vertical
	draw_line(Vector2(30, 10), Vector2(95, 10), Color.WHITE, 5.0)     # palo de arriba
	draw_line(Vector2(95, 10), Vector2(95, 40), Color.WHITE, 5.0)     # cuerda

	# el muñeco-> arte por cada fallo
	if errors >= 1:   #cabeza
		draw_arc(Vector2(95, 58), 18.0, 0.0, TAU, 32, Color.WHITE, 5.0)
	if errors >= 2:   #cuerpo
		draw_line(Vector2(95, 76), Vector2(95, 130), Color.WHITE, 5.0)
	if errors >= 3:   #brazo izq
		draw_line(Vector2(95, 90), Vector2(70, 112), Color.WHITE, 5.0)
	if errors >= 4:   #brazo d
		draw_line(Vector2(95, 90), Vector2(120, 112), Color.WHITE, 5.0)
	if errors >= 5:   #pierna izq
		draw_line(Vector2(95, 130), Vector2(72, 165), Color.WHITE, 5.0)
	if errors >= 6:   #pierna d
		draw_line(Vector2(95, 130), Vector2(118, 165), Color.WHITE, 5.0)
