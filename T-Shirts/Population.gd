extends Node
class_name Population

var random_seed:=0
var rng := RandomNumberGenerator.new()

## Les agents qui composent la population
var agents:Array[Agent]
## Les paires d'index des agents mis en binôme
var paires:Array[Vector2i]

enum Couleur{
	ROUGE = 0,
	BLEU = 1
}

func _init(rseed:int,liste_agents):
	random_seed = rseed
	agents = liste_agents
	if random_seed == 0:
		rng.randomize()
	else : 
		rng.seed = random_seed
	for agent in agents:
		if agent is MajoriteType:
			agent.updateType.connect(updateMemoryType)
	

## Remplit le tableau de paires
func assign_paires()->void:
	var agents_non_assignes:Array[int]
	agents_non_assignes.resize(agents.size())
	for i in range(agents.size()):
		agents_non_assignes[i] = i
	
	while (agents_non_assignes.size()>1):
		var index_a1:int = agents_non_assignes.pop_at(rng.randi_range(0,agents_non_assignes.size()-1))
		var index_a2:int = agents_non_assignes.pop_at(rng.randi_range(0,agents_non_assignes.size()-1))
		paires.append(Vector2i(index_a1,index_a2))

func rencontres()->void:
	for paire in paires:
		rencontre(agents[paire.x], agents[paire.y])

func rencontre(agent1:Agent,agent2:Agent)->void:
	var couleur1:=agent1.current_shirt
	var couleur2:=agent2.current_shirt
	agent1.rencontre(couleur2)
	agent2.rencontre(couleur1)
	
	
func updateMemoryType(type:int,couleur_portee:Couleur,couleur_vue:Couleur):
	for agent in agents:
		if agent is MajoriteType and agent.type == type:
			agent.memory.push_front(Vector2i(couleur_portee,couleur_vue))

##les agents ont-ils tous la même couleur
func continuer():
	var premiere_couleur = agents[0].current_shirt
	for agent in agents:
		if agent.current_shirt != premiere_couleur : return true
	return false

	
	
	
