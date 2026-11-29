# SMA Jeu du T-Shirt

**Théo HOURMAND**

Implémentation du jeu du T-shirt

Ce projet est réalisé avec le moteur de jeu Godot, principalement car je suis à l'aise avec le GDscript.
Pour ne pas avoir à télécharger le moteur Godot (bien qu'il soit très léger et que tout le monde devrait l'avoir), j'ai mis à disposition des exécutables pour lancer des parties de jeu du T-shirt avec personalisation de la population :

**[Télécharger l'exécutable](https://github.com/TheoXymore/SMA_Axelrod/releases)**

Il est possible de regarder le code sans avoir le moteur, cependant, celui-ci ajoute des fichiers de configuration et des objets appelées "Scènes" (.tscn). Les parties concernant le code du projet sont dans les fichiers 

- Simulation.gd
- Population.gd
- Agents/Agent.gd (et tous les fichiers en .gd de ce dossier pour les différentes règles de mise à jour)

## Journal de bord

### Etape 1 : le jeu de base

J'ai souhaiter procéder similairement à la partie 1. Le coueur du projet (simulation des parties) a été fait à la main tandis que la partie UI pour l'executable a été créée à l'aide de l'IA pour ne pas perdre de temps dessus.
J'ai encore une fois décomposé le projet en 3 couches :

- **Agent** :
  - La classe représnetant un type d'agent, c'est à dire principalement sa gestion de mémoire et sa règle de mise à jour.
  - C'est une fois encore une classe abstraite qui définit cette fois-ci la méthode choix_shirt() pour changer de t-shirt porté
  - Cette méthode n'est appelée que lorsque l'agent face à soi ne porte pas la même couleur de t-shirt.
  - Un agent a donc une mémoire (les couleurs qu'il a vues précédemment) ainsi qu'un t-shirt actuellement porté.

- **Population** :
  - La classe population permet de faire se rencontrer tous les agents aléatoirement, et les laisser agir en conséquences.
  - C'est ici que sont formées les paires à chaque tour de rencontre.
  - La classe Population met à disposition les méthodes permettant donc de démarrer un nouveau tour de rencontres, vérifier si tous les agents ont la même couleur, compter le nombre d'agents de chaque couleur...
  - Il est possible de mélanger les règles dans une population pour étudier son évolution si tout le monde ne suit pas la même règle.

- **Simulation** :
  - La classe Simulation est celle qui génère la population puis lance un certain nombre de tours de rencontres jusqu'à ce que tout le monde ait la même couleur ou que trop de tours se soient écoulés

- **Chaque Agent**

  - **Majorité simple** : Prendre la couleur vue la plus souvent
	- Cette règle ne prend en compte que la couleur que son adversaire portait lors des rencontres
	
  - **Majorité par type** : Mettre en commun sa mémoire avec ceux de son type
	- Très similaire à Majorité simple (c'est d'ailleurs pour ça qu'il étend cette classe), mais la mémoire est gérée différemment
	- Lors de chauqe rencontre, plutôt que de modifier sa mémoire lui-même, il envoie un signal (équivalement d'un appel au composite dans Godot) à la population pour mettre à jour les mémoires de tous les agents de son type
	- On pourrait comparer cela à un agent qui appartient à un groupe social et qui communique avec ses membres
	
  - **Plus forte récompense cumulée** : Prendre la couleur qui a le plus rapporté
	- Ici, la mémoire est simplement un score pour chaque couleur
	- Ce score est mis à jour lors des victoires mais aussi des défaites, sinon il y aurait un risque de ne jamais converger (car lors de la première défaite après victoires, on ne changerait pas de t-shirt car on prendre celui qui nous a le plus rapporté. Si les agents en face ont la même mentalité, personne ne changera jamais de t-shirt)

- **Mesures**

  - D'après les mesures que j'ai pu faire, avec des populations de 10 agents, les simulations semblent montrer une convergence pour chaque règle après 10 tours en moyenne.
  - Le nombre de tours requis pour converger selon la taille de la population semble suivre une courbe logarithmique.
  - La couleur qui l'emporte est toujours celle qui était majoritaire au début (si 50/50, le résultat est aléatoire puisqu'il dépend de l'assignation des paires).
  - Pour la majorité par type, j'ai constaté que plus les groupes sociaux sont grands, plus la population converge vite !

### Etape 2 : Ajout de deux nouveaux agents

- **Imitateur**
  - Celui-ci prend toujours la même couleur que son adversaire lorsqu'il perd.
  - Mon objectif avec cette simple règle est d'avoir une population qui ne converge pas. En effet, les couleurs ne feront qu'alterner lors des défaites donc le nombre de t-shirt différents n'évolue jamais.
  - Si on met un seul agent dans la population qui ne suit pas cette règle, il permet à la population de converger

- **Aléatoire**
  - Celui-ci se comporte comme l'imitateur mais change selon une certaine probabilité
  - Lorsque cette probabilité est à 1, il se comporte exactement comme l'imitateur
  - Sinon, l'aléatoire permet à la population de converger puisque le nombre de t-shirts différents peut évoluer
  - Plus la probabilité de changer est grande, plus la population converge lentement

### Etape 3

L'étape 3 consiste à ajouter deux modifications au jeu. Celles que j'ai apportées sont :

- **Mémoire** : La longueur de mémoire des agents varie
  - J'ai donc définit une taille de mémoire maximum
  - Selon moi, les populations qui convergent devraient le faire plus lentement puisqu'elles auront accès à moins d'informations
  - Après lancement de simulations, j'ai pu constater que l'inverse s'est produit : les populations avaient tendance à converger plus rapidement
  - Cela s'explique pas le fait que la mémoire limitée pousse les agents à accorder plus d'importance aux observations récentes (la tendance actuelle) plutôt que la situation initiale qui dépendant plus du hasard !

- **Têtus** : une petite part des agents ne change jamais de couleur
  - Soit ils sauront instaurer la mode tôt dans la simulation, soit ils empêcheront la convergence lorsqu'ils seront seuls face au reste de la population
  - J'ignore si ils ont eu un impact possitif sur la tendance lorsque la couleur a convergé vers la leur, mais ils empêchent bel et bien la convergence la plupart du temps !

### Impasses

Bien que j'ai procédé de la même manière que le projet 1 pour les graines aléatoires, sru celui-ci elles ne semblent pas avoir d'effet. Cela fait que mes observations ne sont pas reproductibles, mais elles étaient plutôt des observations sur la tendance plus que des cas particulier observés. Je n'ai pas eu le temps de corriger ce problème.

### Utilisation de l'IA

J'utilise fréquemment l'IA comme outil de développement, pour comprendre des concepts ou des algorithmes, ou bien trouver des intuitions ou des directions. 

Je ne l'ai jamais laissé coder à ma place, sauf pour la classe menu, permettant l'affichage. Je voulais avoir rapidement un moyen de lancer le projet sans télécharger le moteur, et cela passait pas un executable avec une interface graphique. Comme cela prend en général pas mal de temps et que ce n'est pas du tout le sujet du projet, j'ai fait générer une première version de l'interface, que j'ai amélioré sur certains points.

Ce README a été écrit par moi-même.
