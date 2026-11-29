@abstract
extends Node
class_name Agent

enum Couleur{
	ROUGE = 0,
	BLEU = 1
}

var tetu:= false

var memory_size:=10

var current_shirt:Couleur

var rng := RandomNumberGenerator.new()

func reset(graine:int)->void:
	rng.seed = graine
	memory = []
	tetu = false
	current_shirt = rng.randi_range(0,1) as Couleur	
	
#Pour l'implémentation de la modification Mémoire
@abstract
func add_to_memory(couleur_portee:Couleur, couleur_vue:Couleur)
	

var memory:Array[Vector2i]	

@abstract 
func choix_shirt()->void
