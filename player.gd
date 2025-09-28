extends CharacterBody2D

const JUMP_SOUND = preload("uid://db53qsoviu61e")

@onready var jump_sound: AudioStreamPlayer2D = $jumpSound
@onready var dash_sound: AudioStreamPlayer2D = $dashSound
@onready var eating_sound: AudioStreamPlayer2D = $eatingSound
@onready var dashtimer: Timer = $dashtimer
@onready var sprite: Sprite2D = $Sprite2D
@onready var power_text: Label = $PowerText
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

# Movement
var SPEED = 800
const JUMP_VELOCITY = -1467

# Jump
var jump_count = 0
var max_jumps = 1

# Dash
var dashing = true
var dashing_unlocked = false

# Ghost mode
var ghost_mode = false
var can_ghost = false

# --- Unlockable powers ---
func unlock_dash():
	dashing_unlocked = true
	eating_sound.play()
	show_power_text("Her remains let you dash with right click.")

func second_jump():
	max_jumps = 2
	eating_sound.play()
	show_power_text("You can now double jump.")
	
func unlock_ghost():
	can_ghost = true
	eating_sound.play()
	show_power_text("His remains grant you the power of phasing with E.")

# --- Main physics ---
func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		jump_count = 0

	# Jump
	if Input.is_action_just_pressed("Jump") and jump_count < max_jumps:
		velocity.y = JUMP_VELOCITY
		jump_count += 1
		jump_sound.play()

	# Horizontal movement
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Dash
	if Input.is_action_just_pressed("Dash"):
		if dashing_unlocked and dashing:
			dashtimer.start()
			SPEED *= 10
			velocity.x = direction * SPEED
			dash_sound.play()
			dashing = false
			await get_tree().create_timer(2).timeout
			dashing = true

	# Ghost toggle
	if Input.is_action_just_pressed("Shrink"): # still bound to "Shrink"
		if can_ghost:
			toggle_ghost_mode()

	move_and_slide()

# --- Reset dash speed ---
func _on_dashtimer_timeout() -> void:
	SPEED = 800

# --- Ghost Mode ---
func toggle_ghost_mode():
	ghost_mode = !ghost_mode

	if ghost_mode:
		sprite.modulate.a = 0.5
		# Collide only with Death (Layer 3 = 0b100)
		collision_mask = 0b100
	else:
		sprite.modulate.a = 1.0
		# Collide with World (Layer 2 = 0b010) + Death (Layer 3 = 0b100)
		collision_mask = 0b110

# --- Power text popup ---
func show_power_text(text: String):
	power_text.text = text
	power_text.modulate.a = 0.0
	power_text.show()

	var tween = get_tree().create_tween()
	
	# Fade in
	tween.tween_property(power_text, "modulate:a", 1.0, 0.3)
	# Stay visible
	tween.tween_interval(3)
	# Fade out
	tween.tween_property(power_text, "modulate:a", 0.0, 0.5)
	# Hide at the end
	tween.tween_callback(Callable(power_text, "hide"))
