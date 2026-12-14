extends Node3D
var mois : Array = ["janv", "fevr", "avr", "mai", "juin", "juil", "aout", "sept", "oct", "nov","dec"]
var heure : Array = ["01","02","03","04","05","06","07","08","09","10","11","12"]



func _on_interactable_area_button_button_pressed(button: Variant) -> void:
	var mois_selectionee = mois[0]
	for i in range(mois):
		$".".text = str(mois_selectionee)
		mois_selectionee = mois[i+1]
		print(mois_selectionee) 
