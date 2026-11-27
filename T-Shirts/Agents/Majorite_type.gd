extends MajoriteSimple
class_name MajoriteType

signal updateType(type:int,couleur_portee:Couleur,couleur_vue:Couleur)

##Le type de l'agent (le groupe social auquel il appartient)
@export var type:int =0

func rencontre(couleur_vue:Couleur)->void:
	updateType.emit(self.type,self.current_shirt,couleur_vue)
	if self.current_shirt != couleur_vue :
		choix_shirt()
