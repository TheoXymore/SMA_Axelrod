extends Node
class_name Simulation

@export var population:Population
@export var random_seed:int = 0
@export var max_iter:int=1000
var rng:= RandomNumberGenerator.new()

signal message(texte:String)


#Fonction appelée lorsque l'utilisateur change la valeur de la seed
func update_seed()->void:
	if random_seed == 0:
		rng.randomize()
	else :
		rng.seed = random_seed
		
func ecrire(...args:Array)->void:
	var texte := ""
	for a in args:
		texte += str(a)
	print(texte)
	message.emit(texte)

func lancer_simulation(s):
	population.random_seed = s
	var nb_iter:=0
	while population.continuer() && nb_iter < max_iter:
		population.assign_paires()
		population.rencontres()
		nb_iter+=1
		if nb_iter %20 == 0:
			await get_tree().process_frame
	
	
func simulation_manuelle():
	lancer_simulation(random_seed)
	
func simulations_automatiques(n:int):
	for i in range(n):
		lancer_simulation(rng.randi())
	
