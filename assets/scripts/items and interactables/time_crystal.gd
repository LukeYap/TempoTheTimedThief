extends CharacterBody2D
class_name TimeCrystal

@export var time_crystal_tag: String

func _ready() -> void:
	# If the time crystal in this level has already been collected, 
	# change modulation to grayscale.
	if GameManager.time_crystals[time_crystal_tag] == true:
		$AnimatedSprite2D.self_modulate.a = 0.5
		$AnimatedSprite2D.self_modulate = Color(0.0, 0.0, 0.0, 1.0)

# Upon the player colliding with the time crystal,
# tag the crystal as collected (if not collected yet, of course).
# Then remove it.
func _on_pick_up_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		#AudioManager.play_crystal_pickup()
		GameManager.time_crystals[time_crystal_tag] = true
		queue_free()
