extends Agent
#Agent qui change de couleurs selon une certaine probabilité (peut converger grâce à l'aléatoire)
class_name Aleatoire

var proba := 0.5

## Rencontre d'un autre Agent
func rencontre(couleur_vue:Couleur)->void:
	add_to_memory(current_shirt,couleur_vue)

	#Si l'agent qu'il rencontre n'a pas le même t-shirt, on réfléchit à changer de t-shirt
	if self.current_shirt != couleur_vue and !tetu:
		choix_shirt()

func add_to_memory(couleur_portee:Couleur, couleur_vue:Couleur):
	pass #Meme pas besoin de quoi que ce soit en mémoire

func choix_shirt()->void:
	if rng.randf()<proba:
		if current_shirt == Couleur.ROUGE:
			current_shirt = Couleur.BLEU
		else :
			current_shirt = Couleur.ROUGE
