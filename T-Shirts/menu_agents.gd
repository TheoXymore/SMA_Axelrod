extends Control
## Interface de la partie 2.
## Classe générée par IA pour les mêmes raisons que la partie 1

const NOMS:Array[String] = ["Majorité simple", "Majorité par type", "Récompense cumulée", "Imitateur", "Aleatoire"]

var simulation := Simulation.new()
var population := Population.new()


var liste_agents:VBoxContainer
var label_compteur:Label
var sortie:RichTextLabel
var champ_taille:LineEdit
var champ_graine:LineEdit
var champ_max:LineEdit
var champ_n:LineEdit
var champ_memoire: LineEdit
var champ_proba:LineEdit
var champ_tetu:LineEdit
var boutons_lancer:Array[Button] = []

func _ready()->void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(simulation)
	simulation.add_child(population)
	simulation.population = population
	simulation.message.connect(afficher)

	var colonnes := HBoxContainer.new()
	colonnes.add_theme_constant_override("separation", 16)
	add_child(colonnes)
	colonnes.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 8)
	colonnes.add_child(colonne_ajout())
	colonnes.add_child(colonne_agents())
	colonnes.add_child(colonne_simulation())
	colonnes.add_child(colonne_sortie())
	rafraichir()

# ---------- Construction de l'interface ----------

func creer_colonne(titre:String)->VBoxContainer:
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 6)
	col.add_child(creer_label(titre))
	return col

func creer_label(texte:String)->Label:
	var l := Label.new()
	l.text = texte
	return l

func creer_bouton(texte:String, action:Callable)->Button:
	var b := Button.new()
	b.text = texte
	b.pressed.connect(action)
	return b

func creer_champ(valeur:String, largeur:int = 60)->LineEdit:
	var e := LineEdit.new()
	e.text = valeur
	e.custom_minimum_size = Vector2(largeur, 0)
	e.alignment = HORIZONTAL_ALIGNMENT_CENTER
	e.select_all_on_focus = true
	return e

func creer_ligne(texte:String, champ:Control)->HBoxContainer:
	var ligne := HBoxContainer.new()
	ligne.add_child(creer_label(texte))
	ligne.add_child(champ)
	return ligne

func colonne_ajout()->VBoxContainer:
	var col := creer_colonne("Ajouter un agent")
	for nom in NOMS:
		col.add_child(creer_bouton("+ " + nom, ajouter_agent.bind(nom)))
	col.add_child(HSeparator.new())
	col.add_child(creer_label("Population homogène"))
	champ_taille = creer_champ("10")
	col.add_child(creer_ligne("Taille : ", champ_taille))
	for nom in NOMS:
		col.add_child(creer_bouton("Tous : " + nom, remplir.bind(nom)))
	return col

func colonne_agents()->VBoxContainer:
	var col := creer_colonne("Agents")
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label_compteur = creer_label("")
	col.add_child(label_compteur)
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	liste_agents = VBoxContainer.new()
	liste_agents.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(liste_agents)
	col.add_child(scroll)
	return col

func colonne_simulation()->VBoxContainer:
	var col := creer_colonne("Simulation")
	champ_graine = creer_champ("1")
	champ_max = creer_champ("200")
	champ_n = creer_champ("100")
	champ_memoire = creer_champ("0")
	champ_proba = creer_champ("0.5")
	champ_tetu = creer_champ("0")

	col.add_child(creer_ligne("Graine : ", champ_graine))
	col.add_child(creer_ligne("Tours max : ", champ_max))
	col.add_child(creer_ligne("n simulations : ", champ_n))
	col.add_child(creer_ligne("Mémoire (0 = illimitée) : ", champ_memoire))
	col.add_child(creer_ligne("Proba de changer (Aleatoire) : ", champ_proba))
	col.add_child(creer_ligne("Proba têtu : ", champ_tetu))
	
	var b1 := creer_bouton("Lancer 1 simulation", lancer_une)
	var b2 := creer_bouton("Lancer n simulations", lancer_n)
	boutons_lancer = [b1, b2]
	col.add_child(b1)
	col.add_child(b2)
	return col

func colonne_sortie()->VBoxContainer:
	var col := creer_colonne("Sortie")
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_stretch_ratio = 2.0
	sortie = RichTextLabel.new()
	sortie.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sortie.scroll_following = true
	col.add_child(sortie)
	return col

# ---------- Gestion des agents ----------

func creer_agent(nom:String)->Agent:
	match nom:
		"Majorité simple": return MajoriteSimple.new()
		"Majorité par type": return MajoriteType.new()
		"Récompense cumulée": return RecompenseCumulee.new()
		"Imitateur": return Imitateur.new()
		_: return Aleatoire.new()

func ajouter_agent(nom:String)->void:
	population.add_child(creer_agent(nom))
	rafraichir()

func vider()->void:
	for c in population.get_children():
		population.remove_child(c)
		c.queue_free()

func remplir(nom:String)->void:
	vider()
	for i in maxi(1, lire_int(champ_taille, 10)):
		population.add_child(creer_agent(nom))
	rafraichir()

func retirer_agent(a:Agent)->void:
	population.remove_child(a)
	a.queue_free()
	rafraichir()

func changer_type(texte:String, a:MajoriteType)->void:
	if texte.is_valid_int():
		a.type = texte.to_int()

func rafraichir()->void:
	for c in liste_agents.get_children():
		c.queue_free()
	var n := 0
	for a in population.get_children():
		if not (a is Agent):
			continue
		n += 1
		var ligne := HBoxContainer.new()
		ligne.add_child(creer_bouton("✕", retirer_agent.bind(a)))
		ligne.add_child(creer_label(str(a.get_script().get_global_name())))
		if a is MajoriteType:
			ligne.add_child(creer_label("type :"))
			var e := creer_champ(str(a.type), 36)
			e.text_changed.connect(changer_type.bind(a))
			ligne.add_child(e)
		liste_agents.add_child(ligne)
	label_compteur.text = "Agents : %d" % n

# ---------- Lancement ----------

func lire_int(champ:LineEdit, defaut:int)->int:
	var t := champ.text.strip_edges()
	if t.is_valid_int():
		return t.to_int()
	champ.text = str(defaut)
	return defaut
	
func lire_float(champ:LineEdit, defaut:float)->float:
	var t := champ.text.strip_edges().replace(",", ".")
	if t.is_valid_float():
		return clampf(t.to_float(), 0.0, 1.0)
	champ.text = str(defaut)
	return defaut

func afficher(texte:String)->void:
	sortie.add_text(texte + "\n")

func preparer()->bool:
	if population.get_child_count() < 2:
		afficher("Il faut au moins 2 agents.")
		return false
	
	simulation.max_iter = maxi(1, lire_int(champ_max, 1000))
	simulation.memory_size = maxi(0, lire_int(champ_memoire, 0))
	population.proba_tetu = lire_float(champ_tetu, 0.0)
	var p := lire_float(champ_proba, 0.5)
	for a in population.get_children():
		if a is Aleatoire:
			a.proba = p
	sortie.clear()
	return true

func bloquer(etat:bool)->void:
	for b in boutons_lancer:
		b.disabled = etat

func lancer_une()->void:
	if not preparer():
		return
	simulation.simulation_manuelle()

func lancer_n()->void:
	if not preparer():
		return
	bloquer(true)
	await simulation.simulations_automatiques(maxi(1, lire_int(champ_n, 100)))
	bloquer(false)
