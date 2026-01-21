extends CharacterBody2D

# --- НАСТРОЙКИ ПЕРСОНАЖА ---
const SPEED = 450.0            # Умеренная скорость (не слишком быстрая)
const JUMP_VELOCITY = -900.0   # Сила прыжка под высокую гравитацию
const ROTATION_SPEED = 10.0    # Скорость вращения кубика в воздухе
const FALL_MULTIPLIER = 1.8    # Усилитель гравитации при падении (убирает эффект "полета")

# Получаем гравитацию из настроек проекта (рекомендую поставить 3500-4000)
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# 1. ПОСТОЯННОЕ ДВИЖЕНИЕ
	# Кубик всегда бежит вправо с заданной скоростью
	velocity.x = SPEED

	# 2. ФИЗИКА ПРЫЖКА И ГРАВИТАЦИИ
	if is_on_floor():
		# Если мы на земле:
		velocity.y = 0 # Обнуляем вертикальную скорость
		
		# Плавная докрутка угла кубика до 0, 90, 180 или 270 градусов
		var target_rot = round($Sprite2D.rotation / (PI/2)) * (PI/2)
		$Sprite2D.rotation = lerp_angle($Sprite2D.rotation, target_rot, 0.4)
		
		# Прыжок (срабатывает, если кнопка зажата или нажата в момент касания пола)
		if Input.is_action_pressed("ui_accept"):
			velocity.y = JUMP_VELOCITY
	else:
		# Если мы в воздухе:
		var current_gravity = gravity
		# Если кубик начал падать вниз, увеличиваем гравитацию для резкости
		if velocity.y > 0:
			current_gravity *= FALL_MULTIPLIER
		
		velocity.y += current_gravity * delta
		
		# Кубик вращается, пока летит
		$Sprite2D.rotation += ROTATION_SPEED * delta

	# 3. ПРИМЕНЕНИЕ ДВИЖЕНИЯ
	# move_and_slide использует velocity для перемещения узла
	move_and_slide()

	# 4. УСЛОВИЕ СМЕРТИ (ПАДЕНИЕ)
	# Если кубик упал ниже определенной точки, перезапускаем сцену
	if position.y > 1000:
		die()
	if velocity.x == 0:
		die()

# Функция смерти
func die():
	get_tree().reload_current_scene()
	





func _on_area_2d_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
