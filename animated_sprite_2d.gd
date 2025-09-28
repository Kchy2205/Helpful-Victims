extends AnimatedSprite2D
@onready var particles = $particle
var isFalling := false

func _physics_process():
  if !is_on_floor():
	isFalling  = true

  if isFalling && is_on_floor(): # player just landed
	isFalling  = false
	particles.emitting = true
