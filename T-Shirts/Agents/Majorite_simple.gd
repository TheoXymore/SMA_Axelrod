extends Agent
class_name MajoriteSimple

var rouges_vus:int
var bleus_vus:int

func reset(seed:int)->void:
	super.reset(seed)
	rouges_vus = 0
	bleus_vus = 0

func add_to_memory(couleur_portee:Couleur, couleur_vue:Couleur):
	memory.push_back(Vector2i(couleur_portee,couleur_vue))
	if couleur_vue == Couleur.ROUGE : rouges_vus+=1
	else : bleus_vus+=1
	if memory_size > 0 and memory.size() > memory_size:
		var removed = memory.pop_front()
		if removed.y == Couleur.ROUGE : rouges_vus -= 1
		else : bleus_vus -= 1
	
## Rencontre d'un autre Agent
func rencontre(couleur_vue:Couleur)->void:
	add_to_memory(current_shirt,couleur_vue)

	#Si l'agent qu'il rencontre n'a pas le même t-shirt, on réfléchit à changer de t-shirt
	if self.current_shirt != couleur_vue and !tetu :
		choix_shirt()

func trouver_couleur_majoritaire()->Couleur:
	if bleus_vus>rouges_vus : return Couleur.BLEU
	elif bleus_vus<rouges_vus : return Couleur.ROUGE
	else : return current_shirt #Si égalité, ne change pas de couleur

func choix_shirt()->void:
	current_shirt = trouver_couleur_majoritaire()
