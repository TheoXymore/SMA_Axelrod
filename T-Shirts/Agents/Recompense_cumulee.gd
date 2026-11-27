extends Agent
class_name RecompenseCumulee

var reussiteBleu:= 0
var reussiteRouge:= 0

## Rencontre d'un autre Agent
func rencontre(couleur_vue:Couleur)->void:
	memory.push_front(Vector2i(self.current_shirt,couleur_vue))
	#Si l'agent voit le même t-shirt, il met à jour le score
	if couleur_vue == self.current_shirt:
		if current_shirt == Couleur.ROUGE: reussiteRouge+=1
		else : reussiteBleu+=1
	#Si l'agent qu'il rencontre n'a pas le même t-shirt, on réfléchit à changer de t-shirt
	else :
		choix_shirt()

func choix_shirt()->void:
	if reussiteBleu>reussiteRouge: current_shirt=Couleur.BLEU
	elif reussiteRouge>reussiteBleu: current_shirt=Couleur.ROUGE
	#Si egalité, ne change pas de couleur
