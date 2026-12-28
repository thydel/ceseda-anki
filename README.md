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

## Objectif

- Une fiche par entrée du corpus, avec son numéro et son chemin au recto.
- Au verso, le texte intégral, de préférence en HTML, et un lien Légifrance.
- Envisager une variante tronquée pour les textes exceptionnellement longs,
  sans couper le balisage HTML ni perdre la version intégrale.
- Générer un CSV importable dans Anki par un traitement déterministe, sans LLM.

Le corpus est un instantané : le texte officiel applicable reste la référence.

Projet personnel, développé avec l'assistance de ChatGPT sous la supervision
de Thierry.
