# CESEDA — Deck Anki intégral

Produire, de la manière la plus simple et reproductible possible, un deck Anki
couvrant l'ensemble des articles du CESEDA, sans sélection ni résumé par LLM.

## Données sources

Le [corpus JSON](https://github.com/thydel/ceseda/blob/main/out/ceseda-text.json)
du projet [ceseda](https://github.com/thydel/ceseda) contient 2 498 articles et
annexes dans l'ordre du code. Il est issu des archives ouvertes LEGI de la DILA,
importées dans SQLite avec [legi.py](https://github.com/Legilibre/legi.py), puis
extraites par [SQL](https://github.com/thydel/ceseda/blob/main/src/ceseda.sql).
Le JSON conserve notamment le numéro, la hiérarchie, le HTML original et les
notes de chaque entrée.

[Construire et mettre à jour la base LEGI SQLite](LEGI.md).

## Production du JSON

Depuis la racine du dépôt, avec Make, SQLite et jq installés (`sudo apt install make sqlite3 jq`
si nécessaire), et la base produite avec [LEGI.md](LEGI.md) :

```sh
make json
jq length out/ceseda.json
```

Par défaut, `LEGI_WORK` vaut `/data/legi`. Pour un autre emplacement :
`make json LEGI_WORK=/autre/chemin`.

Le [SQL](src/ceseda.sql) est repris sans modification du dépôt CESEDA :
il suit le sommaire officiel, conserve l'ordre du code et sélectionne les
articles et annexes en vigueur à la date d'exécution. Il ne fait aucune
sélection pédagogique ni géographique.

SQLite renvoie le chemin hiérarchique comme une chaîne JSON ; jq le remet
sous forme de tableau. Le HTML et les notes d'origine restent intacts.
Le script historique `textualize.py` n'est plus nécessaire. Le fichier final
n'est remplacé que si SQLite et jq réussissent et que le résultat n'est pas
vide. Le nombre d'entrées peut changer selon la date et la version de LEGI.

Le JSON est intégral, même pour les articles très longs. Une éventuelle
variante tronquée sera produite au stade du deck : couper uniquement entre
blocs HTML complets (un tableau reste entier ou est omis), avec un parseur,
sans couper une chaîne HTML à une longueur arbitraire.

## Production du deck

À partir du JSON déjà produit, sans SQLite ni LLM :

```sh
make deck
```

Importer `out/ceseda.csv` dans Anki (type de note Basique, premier champ
recto, deuxième champ verso, troisième colonne tags). Les en-têtes du CSV
indiquent le séparateur, le HTML, le deck et la colonne des tags.

- Une fiche par article ou annexe, numéro et chemin au recto.
- Au verso, lien Légifrance puis champ HTML intégral, sans troncature.
- Tags issus de la partie, du livre et du titre, comme dans le deck précédent.
- Les notes du champ `nota` restent dans le JSON source.

Le corpus est un instantané : le texte officiel applicable reste la référence.

Projet personnel, développé avec l'assistance de ChatGPT sous la supervision
de Thierry.
