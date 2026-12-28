# 2026-12-28T21:02+01:00

## Objectif

Produire le corpus JSON intégral à partir de la base `legi.sqlite` existante
dans `LEGI_WORK` (par défaut `/data/legi`), depuis le clone de ceseda-anki.

Le SQL et la procédure figurent déjà dans le [README](../README.md).
Aucune installation de scripts dans l'espace LEGI, aucun téléchargement,
aucune mise à jour de la base ou conversion du HTML en texte brut.

## Espace de travail

Thierry valide la branche `2026-12-28-b` issue de `main`. Les branches
importées restent des références inchangées.

Depuis le clone principal, après création de la branche distante :

```sh
git fetch origin
git worktree add --track -b 2026-12-28-b ../ceseda-anki-2026-12-28-b origin/2026-12-28-b
```

Exécuter la suite depuis le nouveau worktree.

## Exécution et contrôles

- Rejouer la procédure du README depuis le worktree retenu.
- Vérifier le nombre d'entrées et que leurs identifiants sont uniques.
  Conserver tous les articles et annexes en vigueur, sans troncature.
- Examiner la taille du JSON et les dix plus grands corps HTML.

```sh
jq -e 'length > 0 and length == (map(.id) | unique | length) and all(.[]; (.id // "") != "")' out/ceseda.json
du -h out/ceseda.json
jq -r 'map({numero, longueur: ((.html // "") | length)}) | sort_by(.longueur) | reverse | .[:10][] | [.numero, .longueur] | @tsv' out/ceseda.json
```

La longueur est exprimée en caractères HTML, balisage compris, pas en octets.
Noter les résultats et publier le JSON dans la branche de travail après
validation. La génération du deck viendra ensuite, sans troncature pour sa
première version.
