@tool
class_name XRToolsInteractableAreaButton
extends Area3D


## XR Tools Interactable Area Button script
##
## The interactable area button detects objects and areas intering its
## area, and moves an associated button object using a tween to animate
## the movement.


## Button pressed event
signal button_pressed(button)

## Button released event
signal button_released(button)


## Button object
@export var button := NodePath()

## Displacement when pressed
@export var displacement : Vector3 = Vector3(0.0, -0.02, 0.0)

## Displacement duration
@export var duration : float = 0.1


## If true, the button is pressed
var pressed : bool = false

## Dictionary of trigger items pressing the button
var _trigger_items := {}

## Tween for animating button
var _tween: Tween

# Node references
@onready var _button: Node3D = get_node(button)

# Button positions
@onready var _button_up := _button.transform.origin
@onready var _button_down := _button_up + displacement


# Add support for is_xr_class on XRTools classes
func is_xr_class(xr_name:  String) -> bool:
	return xr_name == "XRToolsInteractableAreaButton"


# Called when the node enters the scene tree for the first time.
func _ready():
	# Connect area signals
	if area_entered.connect(_on_button_entered):
		push_error("Unable to connect button area signal")
	if area_exited.connect(_on_button_exited):
		push_error("Unable to connect button area signal")
	if body_entered.connect(_on_button_entered):
		push_error("Unable to connect button area signal")
	if body_exited.connect(_on_button_exited):
		push_error("Unable to connect button area signal")


# Called when an area or body enters the button area
func _on_button_entered(item: Node3D) -> void:
	# Add to the dictionary of trigger items
	_trigger_items[item] = item

	# Detect transition to pressed
	if !pressed:
		# Update state to pressed
		pressed = true

		# Kill the current tween
		if _tween:
			_tween.kill()

		# Construct the button animation tween
		_tween = create_tween()
		_tween.set_trans(Tween.TRANS_LINEAR)
		_tween.set_ease(Tween.EASE_IN_OUT)
		_tween.tween_property(_button, "position", _button_down, duration)

		# Emit the pressed signal
		button_pressed.emit(self)


# Called when an area or body exits the button area
func _on_button_exited(item: Node3D) -> void:
	# Remove from the dictionary of triggered items
	_trigger_items.erase(item)

	# Detect transition to released
	if pressed and _trigger_items.is_empty():
		# Update state to released
		pressed = false

		# Kill the current tween
		if _tween:
			_tween.kill()

		# Construct the button animation tween
		_tween = create_tween()
		_tween.set_trans(Tween.TRANS_LINEAR)
		_tween.set_ease(Tween.EASE_IN_OUT)
		_tween.tween_property(_button, "position", _button_up, duration)

		# Emit the released signal
		button_released.emit(self)


# Check button configuration
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()

	# Ensure a button has been specified
	if not get_node_or_null(button):
		warnings.append("Button node to animate must be specified")

	# Ensure a valid duration
	if duration <= 0.0:
		warnings.append("Duration must be a positive number")

	return warnings


func _on_button_pressed_2(button: Variant) -> void:
	var mois : Array = ["janv", "fevr", "avr", "mai", "juin", "juil", "aout", "sept", "oct", "nov","dec"]
	var heure : Array = ["01","02","03","04","05","06","07","08","09","10","11","12"]
	var mois_selectionee = mois[0]
	for i in range(mois):
		self.text = str(mois_selectionee)
		mois_selectionee = mois[i+1]
		print(mois_selectionee) 

func _on_button_pressed(button: Variant) -> void:
	print("ok")


func _on_button_v_button_pressed(button: Variant) -> void:
	if AutolaodVariable.v_snap == true:
		$"../../../../../Lumiere_Ambiance_05".show()
		$"../../../../../Lumiere_Ext".show()
		$"../../../../../SpotLight3D".show()
		$"../../../../../AreaLight3D".show()
		$"../../../../../DirectionalLight3D".show()

func _on_button_r_button_pressed(button: Variant) -> void:
	if AutolaodVariable.r_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Waiting Screen/Waiting_Screen".show()
		$"../../../periscope/Mannette_Cable_Fin/Console/FenteChien".show()
		$"../../../periscope/Mannette_Cable_Fin/Console/Fenteconst".show()
		$"../../../periscope/Mannette_Cable_Fin/Console/Fentevac".show()

func _on_button_b_button_pressed(button: Variant) -> void:
	if AutolaodVariable.b_snap == true:
		$"../../../../../Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_Ecran_004_HI/Date".show()
		$"../../../../../Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_Ecran_004_HI/Heure Atomique".show()
		$"../../../../../Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_Ecran_004_HI3/Grille".show()
		$"../../../../../Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_PetitEcran_001_HI/Heure".show()
		$"../../../../../Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_PetitEcran_001_HI/Mois".show()

func _on_flèche_gauche_button_pressed(button: Variant) -> void:
	if AutolaodVariable.chien_compteur == 0 and AutolaodVariable.chien_snap == true :
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
	elif AutolaodVariable.chien_compteur == 1 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur -= 1
	elif AutolaodVariable.chien_compteur == 2 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur -= 1
	elif AutolaodVariable.chien_compteur == 3 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur -= 1
	elif AutolaodVariable.chien_compteur == 4 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		AutolaodVariable.chien_compteur -= 1
		
		
	if AutolaodVariable.const_compteur == 0 and AutolaodVariable.const_snap == true :
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
	elif AutolaodVariable.const_compteur == 1 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur -= 1
	elif AutolaodVariable.const_compteur == 2 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur -= 1
	elif AutolaodVariable.const_compteur == 3 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur -= 1
	elif AutolaodVariable.const_compteur == 4 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		AutolaodVariable.const_compteur -= 1
		
		
	if AutolaodVariable.vac_compteur == 0 and AutolaodVariable.vac_snap == true :
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
	elif AutolaodVariable.vac_compteur == 1 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur -= 1
	elif AutolaodVariable.vac_compteur == 2 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur -= 1
	elif AutolaodVariable.vac_compteur == 3 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur -= 1
	elif AutolaodVariable.vac_compteur == 4 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		AutolaodVariable.vac_compteur -= 1

func _on_fleche_droite_button_pressed(button: Variant) -> void:
	if AutolaodVariable.chien_compteur == 0 and AutolaodVariable.chien_snap == true :
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur += 1 
	elif AutolaodVariable.chien_compteur == 1 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur += 1
	elif AutolaodVariable.chien_compteur == 2 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur += 1
	elif AutolaodVariable.chien_compteur == 3 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_9".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		AutolaodVariable.chien_compteur += 1
	elif AutolaodVariable.chien_compteur == 4 and AutolaodVariable.chien_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Chien/C_5".show()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_10".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_8".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_7".hide()
		$"../../../periscope/Amac/Macintosh_001/Chien/C_6".hide()
		
		
	if AutolaodVariable.const_compteur == 0 and AutolaodVariable.const_snap == true :
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur += 1 
	elif AutolaodVariable.const_compteur == 1 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur += 1
	elif AutolaodVariable.const_compteur == 2 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur += 1
	elif AutolaodVariable.const_compteur == 3 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".hide()
		AutolaodVariable.const_compteur += 1
	elif AutolaodVariable.const_compteur == 4 and AutolaodVariable.const_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Constellation/Capricorne2".show()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Virgo2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Aquarius2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Balance2".hide()
		$"../../../periscope/Amac/Macintosh_001/Constellation/Grande Ourse2".hide()
		
		
	if AutolaodVariable.vac_compteur == 0 and AutolaodVariable.vac_snap == true :
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur += 1
	elif AutolaodVariable.vac_compteur == 1 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur += 1
	elif AutolaodVariable.vac_compteur == 2 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur += 1
	elif AutolaodVariable.vac_compteur == 3 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".hide()
		AutolaodVariable.vac_compteur += 1
	elif AutolaodVariable.vac_compteur == 4 and AutolaodVariable.vac_snap == true:
		$"../../../periscope/Amac/Macintosh_001/Vacance/Poisson2".show()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Piscine2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Jonkler2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Dauphin2".hide()
		$"../../../periscope/Amac/Macintosh_001/Vacance/Chat2".hide()

func _on_button_mois_button_pressed(button: Variant) -> void:
	var balle = $"Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_Ecran_004_HI3/Grille/Balle"
	balle.position = balle.position + Vector3(0.005, 0.0, 0.035)

func _on_button_heure_button_pressed(button: Variant) -> void:
	var balle = $"Tableau de Bord/Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_Ecran_004_HI3/Grille/Balle"
	balle.position = balle.position + Vector3(0.045, 0.030, 0)
