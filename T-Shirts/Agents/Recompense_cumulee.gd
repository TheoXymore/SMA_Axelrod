extends Agent
class_name RecompenseCumulee

var reussiteBleu:= 0
var reussiteRouge:= 0

func reset(seed:int)->void:
	super.reset(seed)
	reussiteBleu = 0
	reussiteRouge = 0

## Rencontre d'un autre Agent
func rencontre(couleur_vue:Couleur)->void:
	add_to_memory(current_shirt,couleur_vue)
	if current_shirt != couleur_vue and !tetu:
		choix_shirt()

func add_to_memory(couleur_portee:Couleur, couleur_vue:Couleur):
	memory.push_back(Vector2i(couleur_portee,couleur_vue))

	if couleur_vue == couleur_portee:
		if current_shirt == Couleur.ROUGE: reussiteRouge+=1
		else : reussiteBleu+=1
		
	else :
		#Baisse du score du t-shirt porté puisqu'il n'a pas raporté (sinon risque de ne pas converger)
		if current_shirt == Couleur.ROUGE: reussiteRouge-=1
		else : reussiteBleu-=1
		
	if memory_size > 0 and memory.size() > memory_size:
		match memory.pop_front():
			Vector2i(Couleur.ROUGE,Couleur.ROUGE):
				#victoire avec t-shirt rouge
				reussiteRouge -= 1
			Vector2i(Couleur.ROUGE,Couleur.BLEU):
				#défaite avec t-shirt rouge
				reussiteRouge +=1

			Vector2i(Couleur.BLEU,Couleur.ROUGE):
				#défaite avec t-shirt bleu
				reussiteBleu += 1

			Vector2i(Couleur.BLEU,Couleur.BLEU):
				#victoire avec t-shirt bleu
				reussiteBleu -= 1

		

func choix_shirt()->void:
	if reussiteBleu>reussiteRouge: current_shirt=Couleur.BLEU
	elif reussiteRouge>reussiteBleu: current_shirt=Couleur.ROUGE
	#Si egalité, ne change pas de couleur
