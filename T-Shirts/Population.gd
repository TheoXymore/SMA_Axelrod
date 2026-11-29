extends Node
class_name Population

var random_seed:=0
var rng := RandomNumberGenerator.new()
var memory_size:=0
var proba_tetu:=0.0

## Les agents qui composent la population
#var agents:Array[Agent]
#Remplacé par les enfants de ce noeud dans l'arborescence (même utilité qu'une liste mais plus compréhensible et efficace dans godot)
## Les paires d'index des agents mis en binôme
var paires:Array[Vector2i]

func compter() -> Vector2i:
	var rouge := 0
	var bleu := 0
	for agent in get_children():
		if agent.current_shirt == Agent.Couleur.ROUGE:
			rouge += 1
		else : 
			bleu += 1 
	return Vector2i(rouge,bleu)

func init(rseed:int=0, msize:int=0):
	random_seed = rseed
	memory_size = msize
	#agents = liste_agents
	if random_seed == 0:
		rng.randomize()
	else : 
		rng.seed = random_seed
	for agent in get_children():
		agent.reset(rng.randi())
		agent.memory_size = memory_size
		if rng.randf() < proba_tetu:
			agent.tetu = true
		if agent is MajoriteType:
			if not agent.updateType.is_connected(updateMemoryType):
				agent.updateType.connect(updateMemoryType)	

## Remplit le tableau de paires (initialisation
func assign_paires()->void:
	paires.clear()
	var agents_non_assignes:Array[int]
	agents_non_assignes.resize(get_children().size())
	for i in range(get_children().size()):
		agents_non_assignes[i] = i
	
	while (agents_non_assignes.size()>1):
		var index_a1:int = agents_non_assignes.pop_at(rng.randi_range(0,agents_non_assignes.size()-1))
		var index_a2:int = agents_non_assignes.pop_at(rng.randi_range(0,agents_non_assignes.size()-1))
		paires.append(Vector2i(index_a1,index_a2))
		

func rencontres()->void:
	for paire in paires:
		rencontre(get_child(paire.x), get_child(paire.y))

func rencontre(agent1:Agent,agent2:Agent)->void:
	var couleur1:=agent1.current_shirt
	var couleur2:=agent2.current_shirt
	agent1.rencontre(couleur2)
	agent2.rencontre(couleur1)
	
func updateMemoryType(type:int,couleur_portee:Agent.Couleur,couleur_vue:Agent.Couleur):
	for agent in get_children():
		if agent is MajoriteType and agent.type == type:
			agent.add_to_memory(couleur_portee,couleur_vue)

##les agents ont-ils tous la même couleur
func continuer()->bool:
	var premiere_couleur = get_child(0).current_shirt
	for agent in get_children():
		if agent.current_shirt != premiere_couleur : return true
	return false

	
	
	
