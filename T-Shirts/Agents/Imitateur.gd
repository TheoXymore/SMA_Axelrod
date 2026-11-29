extends Agent
##Agent qui prend la couleur de son adversaire dès qu'il a perdu. Risque de ne pas converger si uniquement des Immitateurs
class_name Imitateur

var couleur_vue:Couleur

## Rencontre d'un autre Agent
func rencontre(couleur_vue:Couleur)->void:
	add_to_memory(current_shirt,couleur_vue)

	#Si l'agent qu'il rencontre n'a pas le même t-shirt, on réfléchit à changer de t-shirt
	if self.current_shirt != couleur_vue and !tetu:
		choix_shirt()

func add_to_memory(couleur_portee:Couleur, couleur_vue:Couleur):
	self.couleur_vue = couleur_vue
	
func choix_shirt()->void:
	current_shirt = couleur_vue
