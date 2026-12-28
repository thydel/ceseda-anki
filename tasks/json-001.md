# 2026-12-28T21:18+01:00

Thierry confirme l'exécution réussie de `make json` sur sa base réelle,
le contrôle des identifiants (`true`) et une taille d'environ 4 Mo.
L'annexe 10 atteint 272 856 caractères HTML, l'article L446-2 en compte
24 085. Le JSON intégral peut être versionné ; son push reste à faire.

# 2026-12-28T21:06+01:00

Le Makefile comporte une unique cible `json`. Il utilise `LEGI_WORK`,
lit la base en lecture seule et écrit dans `out/` du worktree.

Tests locaux avec une sortie SQLite simulée : chemin paramétrable (y compris
avec espace), conversion jq et conservation du JSON précédent en cas d'erreur.
SQLite réel et corpus complet non testés ici. Thierry exécute `make json`
puis les contrôles ci-dessous. Décider ensuite, selon sa taille, si le JSON
produit doit être versionné ou rester un artefact local.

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
Noter les résultats ; ne publier le JSON qu'après décision sur son
versionnement. La génération du deck viendra ensuite, sans troncature pour sa
première version.
