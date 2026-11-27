extends Agent
class_name MajoriteSimple

var rouges_vus:int
var bleus_vus:int

## Rencontre d'un autre Agent
func rencontre(couleur_vue:Couleur)->void:
	memory.push_front(Vector2i(self.current_shirt,couleur_vue))
	if couleur_vue == Couleur.ROUGE : rouges_vus+=1
	else : bleus_vus+=1
	
	#Si l'agent qu'il rencontre n'a pas le même t-shirt, on réfléchit à changer de t-shirt
	if self.current_shirt != couleur_vue :
		choix_shirt()

func trouver_couleur_majoritaire()->Couleur:
	if bleus_vus>rouges_vus : return Couleur.BLEU
	elif bleus_vus<rouges_vus : return Couleur.ROUGE
	else : return current_shirt #Si égalité, ne change pas de couleur

func choix_shirt()->void:
	current_shirt = trouver_couleur_majoritaire()
