extends Node

#letras-->si esta en la palabra se descubre ,si no +1 fallo

#valores con "final"
const LETTER_SCENE := preload("res://letter.tscn")
const MAX_ERRORS := 6
const ALPHABET := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
const WORDS := ["DAM", "SUSPENSO", "RODRIGO", "CODIGO", "TRABAJO", "RIBERA", "PANTALLA", "TECLADO"]

#valores que si cambian
var word := ""
var used := []      # letras ya pulsadas
var errors := 0

@onready var word_label = $WordLabel
@onready var errors_label = $ErrorsLabel
@onready var message_label = $MessageLabel
@onready var spawn_timer = $SpawnTimer
@onready var ahorcado = $Ahorcado


func _ready() -> void:
	nueva_partida()


func nueva_partida() -> void:#choose la palabra y vacia letras usadas
	word = WORDS.pick_random()
	used.clear()
	errors = 0
	ahorcado.actualizar_fallos(0)#borra el dibujo del ahorcado
	message_label.text = ""
	actualizar_textos()
	spawn_timer.start()


#pone C _ _ S _ S y fallos
func actualizar_textos() -> void:
	var shown := ""
	for ch in word:
		shown += (ch if used.has(ch) else "_") + " "
	word_label.text = shown
	errors_label.text = "Fallos: %d/%d" % [errors, MAX_ERRORS]
#recorre la palabra letra por letra si esta en used -> la escribe



#lo llama el timer de spwn
func spawn_letra() -> void:
	var letter = LETTER_SCENE.instantiate()

	# 1/4 de las veces una letra de la palabra
	if randf() < 0.25:
		letter.character = word[randi() % word.length()]
	else:
		letter.character = ALPHABET[randi() % ALPHABET.length()]

	#debajo de la pantalla--> lanza hacia arriba
	#lo mismo que los bichos del otro juego pero con caida
	var x := randf_range(70, 410)
	letter.position = Vector2(x, 780)
	letter.linear_velocity = Vector2((240 - x) * randf_range(0.1, 0.5), -randf_range(850, 960))

	letter.pulsada.connect(al_pulsar_letra)
	add_child(letter)#add_child la mete en juego-->gravedad
	#la señal, la lista-->funcion/accion pulsar


#cuando se pulsa -->al_pulsar_letra
func al_pulsar_letra(c: String) -> void:
	if used.has(c):
		return##si pulsas dos veces la misma letra no pasa nada
	used.append(c)

	#error contador
	if not word.contains(c):
		errors += 1
		ahorcado.actualizar_fallos(errors)#dibuja una parte mas del ahorcado
	actualizar_textos()

	if errors >= MAX_ERRORS:
		final_partida("Has perdido\nLa palabra era " + word)
	elif not word_label.text.contains("_"):
		final_partida("Palabra completada!")

#para el spawn,letras fuera, Y espera 2seg para volver a iniciar partida
func final_partida(text: String) -> void:
	spawn_timer.stop()
	get_tree().call_group("letters", "queue_free")   # borra las letras que quedan
	message_label.text = text
	await get_tree().create_timer(2.0).timeout#el pause en medio de partidas
	nueva_partida()


# La zona de peligro detecta las letras que caen fuera de la pantalla.
func _on_zona_peligro_body_entered(body: Node2D) -> void:
	if body.is_in_group("letters") and body.linear_velocity.y > 0.0:
		body.queue_free()
