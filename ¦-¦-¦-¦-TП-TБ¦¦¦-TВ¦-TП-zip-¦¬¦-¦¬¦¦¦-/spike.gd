extends Area2D

func _on_body_entered(body):
	# Проверяем, что в шип врезался именно игрок
	# (У твоего игрока должно быть имя "Player" или он должен быть в группе "player")
	if body.name == "Player":
		print("Игрок погиб!")
		# Перезагружаем текущую сцену (уровень начнется заново)
		get_tree().reload_current_scene()
		
