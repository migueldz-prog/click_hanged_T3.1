========Actualización del proyecto Click Hanged========

He añadido una zona de peligro en la parte inferior de la pantalla usando Area2D.

Funcionamiento:
- Las letras están en la capa de colisión 1.
- La zona de peligro está en la capa 2 y detecta la capa 1 mediante su máscara.
- Cuando una letra entra en la zona, Godot emite la señal body_entered.
- Como las letras empiezan debajo de la pantalla y salen hacia arriba, la función comprueba también que la letra esté cayendo (`linear_velocity.y > 0`). Así no se elimina al subir, solo cuando vuelve a caer.
- La función _on_zona_peligro_body_entered() comprueba que el objeto pertenece al grupo letters y lo elimina.

Modificaciones:
- main.tscn: añadido ZonaPeligro, su CollisionShape2D y la conexión de la señal.
- main.gd: se ha añadido la función que recibe la señal y elimina las letras.
- letter.gd: se ha quitado el borrado por posición, porque ahora lo hace la zona de peligro.

Por lo que con esta actualización se ha conseguido añadir un sistema de deteccion de colisiones al juego utilizando Area2D, capas, máscaras y señales, manteniendo el juego base.
