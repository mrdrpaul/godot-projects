extends CanvasLayer

signal abilityMessage

func _ready():
	$AbilityNotification.hide()

func ability_message(ability):
	$AbilityNotification.text = ability
	$AbilityNotification.show()
	await get_tree().create_timer(2.0).timeout
	$AbilityNotification.hide()
