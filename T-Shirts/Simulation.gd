extends Node
class_name Simulation

@export var population:Population
@export var random_seed:int = 0
@export var max_iter:int=1000
@export var memory_size:=0
var rng:= RandomNumberGenerator.new()

var converge_moyenne:=0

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
	#print(texte)
	message.emit(texte)

func lancer_simulation(s)->bool:
	
	population.init(s, memory_size)
	var nb_iter:=0
	while population.continuer() && nb_iter < max_iter:
		population.assign_paires()
		population.rencontres()
		nb_iter+=1
		var result := population.compter()
		ecrire("Tour ",nb_iter, " : ", result[0], " rouge(s), ",result[1], " bleus.")
		if nb_iter%20 == 0 :
			await get_tree().process_frame
	var converge := not population.continuer()
	if converge :
		ecrire("Convergence en ", nb_iter, " tours.")
		converge_moyenne+=nb_iter
	else :
		ecrire("Pas de convergence après ", nb_iter, "tours.")
	return converge
	
	
func simulation_manuelle():
	lancer_simulation(random_seed)
	
func simulations_automatiques(n:int):
	var convergees :=0
	converge_moyenne = 0
	for i in range(n):
		#await = process qui prend plusieur frames, on attend pas activement
		if await lancer_simulation(rng.randi()):
			convergees +=1
		if i%20 == 0 :
			await get_tree().process_frame
	if convergees != 0:
		converge_moyenne/=convergees
	ecrire(convergees, " simulations ont convergé sur ", n, " simulations.")
	if convergees != 0:
		ecrire("Les simulations qui convergent le font en moyenne en ", converge_moyenne," tours.")
