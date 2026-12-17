extends Node

var v_snap = false
var b_snap = false
var r_snap = false

var chien_snap = false
var const_snap = false
var vac_snap = false

var chien_compteur : int = 0
var const_compteur : int = 0
var vac_compteur : int = 0

@onready var balle : MeshInstance3D = $"Export_Cockpit 1/GEO/C_Consoledecommande_GRP/C_TableaudeBord_GRP/C_TableaudeBord_HI/C_Ecrans_GRP/C_Ecran_004_HI3/Grille/Balle"
