# 2026-12-28T21:02+01:00

## Objectif

Produire le corpus JSON intégral à partir de la base `legi.sqlite` existante
dans `LEGI_WORK` (par défaut `/data/legi`), depuis le clone de ceseda-anki.

Le SQL et la procédure figurent déjà dans le [README](../README.md).
Aucune installation de scripts dans l'espace LEGI, aucun téléchargement,
aucune mise à jour de la base ou conversion du HTML en texte brut.

## Espace de travail

Proposition : créer `2026-12-28-b` depuis `main`, après validation par Thierry.
Les branches importées restent des références inchangées.

## Exécution et contrôles

- Rejouer la procédure du README depuis le worktree retenu.
- Vérifier le nombre d'entrées et que leurs identifiants sont uniques.
  Conserver tous les articles et annexes en vigueur, sans troncature.
- Examiner la taille du JSON et les dix plus grands corps HTML.

```sh
du -h out/ceseda.json
jq -r 'map({numero, longueur: ((.html // "") | length)}) | sort_by(.longueur) | reverse | .[:10][] | [.numero, .longueur] | @tsv' out/ceseda.json
```

La longueur est exprimée en caractères HTML, balisage compris, pas en octets.
Noter les résultats et publier le JSON dans la branche de travail après
validation. La génération du deck viendra ensuite, sans troncature pour sa
première version.
