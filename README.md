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

Depuis la racine du dépôt, avec SQLite et jq installés (`sudo apt install jq`
si nécessaire), et la base produite avec [LEGI.md](LEGI.md) :

```sh
export LEGI_WORK="${LEGI_WORK:-/data/legi}"
mkdir -p out
(set -o pipefail; sqlite3 -bail -readonly -json "$LEGI_WORK/legi.sqlite" < src/ceseda.sql | jq -e 'map(.chemin |= fromjson) | select(length > 0)' > out/ceseda.json.tmp && mv out/ceseda.json.tmp out/ceseda.json)
jq length out/ceseda.json
```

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

## Objectif

- Une fiche par entrée du corpus, avec son numéro et son chemin au recto.
- Au verso, le texte intégral, de préférence en HTML, et un lien Légifrance.
- Envisager une variante tronquée pour les textes exceptionnellement longs,
  sans couper le balisage HTML ni perdre la version intégrale.
- Générer un CSV importable dans Anki par un traitement déterministe, sans LLM.

Le corpus est un instantané : le texte officiel applicable reste la référence.

Projet personnel, développé avec l'assistance de ChatGPT sous la supervision
de Thierry.
