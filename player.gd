extends CharacterBody2D

const SPEED := 600.0
const JUMP_VELOCITY := -1000.0
const GRAVITY := 3200.0
const ROTATION_SPEED := 10.0

var is_dead := false

signal died

func _physics_process(delta: float) -> void:
	if is_dead:
		return

	# 중력 + 공중 회전
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		$Visual.rotation += ROTATION_SPEED * delta
	else:
		# 착지 시 90도 단위로 스냅
		$Visual.rotation = snapped($Visual.rotation, PI / 2.0)

	# 자동 전진
	velocity.x = SPEED

	# 점프 (스페이스/엔터)
	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()

	# 낙사
	if position.y > 1000:
		die()

func _unhandled_input(event: InputEvent) -> void:
	if is_dead:
		return
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if is_on_floor():
				velocity.y = JUMP_VELOCITY

func die() -> void:
	if is_dead:
		return
	is_dead = true
	velocity = Vector2.ZERO
	visible = false
	died.emit()
