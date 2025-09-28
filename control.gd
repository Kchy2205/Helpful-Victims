extends Control
@onready var you_win: Label = $Label
@onready var cost: Label = $Label2
@onready var freak: Label = $Label3

func _ready():
	# Start with all text invisible
	you_win.modulate.a = 0.0
	cost.modulate.a = 0.0
	freak.modulate.a = 0.0

	# Sequence of fade-ins
	var tween = get_tree().create_tween()

	# Fade in "You win.."
	tween.tween_property(you_win, "modulate:a", 1.0, 2.0)
	tween.tween_interval(1.0)

	# Fade in "but at what cost?"
	tween.tween_property(cost, "modulate:a", 1.0, 2.0)
	tween.tween_interval(1.0)

	# Fade in "(You enjoyed that you sick freak)"
	tween.tween_property(freak, "modulate:a", 1.0, 2.0)
