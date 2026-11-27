@abstract
extends Node
class_name Agent

enum Couleur{
	ROUGE = 0,
	BLEU = 1
}

var current_shirt:Couleur

@export var random_seed:=0
var rng := RandomNumberGenerator.new()

func init()->void:
	if random_seed == 0:
		rng.randomize()
	else :
		rng.seed = random_seed
	current_shirt = rng.randi_range(0,1) as Couleur
	

var memory:Array[Vector2i]	

@abstract 
func choix_shirt()->void
		
func _ready() -> void:
	init()
