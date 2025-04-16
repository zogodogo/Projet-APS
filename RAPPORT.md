Concernant l'avancement du projet nous sommes sur APS3, plus précisément sur le parseur. De ce que l'on sait, les versions d'APS 0, 1 et 1A sont totalement fonctionnelles pour le typeur comme pour l'évaluateur.

# Evaluateur :

- **Gestion des primitives** :
  Pour la gestion des primitives nous avons choisi au sein de l'évaluateur de les implémenter directement

- **Gestion de l'environnement** :
  Pour la gestion de l'environnement, nous avons choisis de faire un tableau de couples, composé de l'identificateur et de sa valeur ou de son adresse. On aurait pu utiliser un dictionnaire à la place, ce qui nous aurait faciliter les choses. Ensuite, lorsque nous voulons accéder à la valeur associée à l'identificateur, on a utilisé une fonction intermédiaire "match_environnement" qui parcourt l'environement à la recherche de l'identificateur et nous retourne sa valeur associée, quand la valeur n'est pas une adresse.
  Quand la valeur est une adresse, il faut ensuite, après avoir récupéré l'adresse, parcourir la mémoire afin de trouver la valeur associée à l'adresse. On a créé une deuxième fonction intermédiaire dans ce cas-là, appelé "match_memoire", qui retourne donc la valeur associée à la mémoire.

- **Gestion de la mémoire** :
  Pour la mémoire, sa gestion est similaire à celle de l'environnement, la seule différence étant que les couples sont maintenant constitués d'une adresse et de la valeur.
  On a décidé de représenté une adresse par un entier. On a définit une variable globale initialisée à 0, et pour chaque nouvelle adresse créée, on incrémente la variable globale de 1.

- **Gestion du flux de sortie** :
  On a géré différemment la gestion du flux de sortie en fonction des versions d'APS.
  Pour APS0, vu que le flux de sortie est composé d'une valeur unique, on a renvoyé directement la valeur de sortie depuis l'instruction ECHO. Ensuite, cette valeur a été affiché après l'évaluation du programme.
  Contrairement à APS0, les autres versions d'APS peuvent retourner plusieurs valeurs dans le flux de sortie. Pour sa gestion, chaque instruction ECHO a enrichit le flux de sortie. Vu que l'on ajoute les valeurs à gauche du flux de sortie, on devait donc, à la fin, inverser le flux de sortie pour pouvoir afficher le flux dans le bon ordre.

# Répartition du travail

On a toujours travaillé ensemble, que ce soit pendant les heures de TPs, ou en dehors.

# Sources d'inspirations

On s'est fait aidé par Mohamed Mougamadoubougary pour le début d'APS0. On a aussi utilisé ChatGPT quelques fois pour du débogage, ainsi que pour nous aider sur le script de "test.sh".
