class_name Player
extends CharacterBody3D

@export_group("Movement")
@export var walk_speed := 3.0
@export var run_speed := 6.0
@export var aim_speed := 1.5
@export var rotation_speed := 12.0
@export var jump_velocity := 5.0
@export var gravity := 20.0

@export_group("Camera")
@export var mouse_sensitivity := 0.003
@export var pitch_min := -1.2
@export var pitch_max := 0.5

@onready var model_pivot: Node3D = $ModelPivot
@onready var camera_rig: Node3D = $CameraRig
@onready var pitch_pivot: Node3D = $CameraRig/PitchPivot
@onready var spring_arm: SpringArm3D = $CameraRig/PitchPivot/SpringArm3D
@onready var camera: Camera3D = $CameraRig/PitchPivot/SpringArm3D/Camera3D

var is_aiming := false


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		camera_rig.rotate_y(-event.relative.x * mouse_sensitivity)
		pitch_pivot.rotate_x(-event.relative.y * mouse_sensitivity)
		pitch_pivot.rotation.x = clamp(pitch_pivot.rotation.x, pitch_min, pitch_max)

	if event.is_action_pressed("aim"):
		is_aiming = true
	elif event.is_action_released("aim"):
		is_aiming = false

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var cam_basis := Basis(Vector3.UP, camera_rig.rotation.y)
	var direction := (cam_basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	var current_speed: float
	if is_aiming:
		current_speed = aim_speed
	elif Input.is_action_pressed("run"):
		current_speed = run_speed
	else:
		current_speed = walk_speed

	if direction.length() > 0.01:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
		var target_yaw := atan2(direction.x, direction.z)
		model_pivot.rotation.y = lerp_angle(model_pivot.rotation.y, target_yaw, rotation_speed * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, current_speed * 4.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, current_speed * 4.0 * delta)

	if is_aiming:
		model_pivot.rotation.y = camera_rig.rotation.y

	move_and_slide()
