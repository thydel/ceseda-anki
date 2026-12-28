# 2026-12-28T20:03+01:00

- Initialisation de `main` avec le README du projet (commit `7047a419`).
- Création de la branche de travail `2026-12-28` à partir de ce commit.
- Import local de l'arbre et des 182 commits de `thydel/ceseda/main`
  (commit source `f5c3a22286a7ce0c0264888b0c65cf89779d83e8`).

L'import utilise un commit à deux parents : le premier commit du nouveau
dépôt et la tête de l'ancien dépôt. Son arbre est celui de l'ancien dépôt.
Ainsi, le README initial demeure dans l'historique et aucun commit de
l'ancien dépôt n'est perdu.

Procédure Git testée localement (depuis un nouveau clone) :

```sh
git clone --no-checkout https://github.com/thydel/ceseda-anki.git
cd ceseda-anki
git fetch https://github.com/thydel/ceseda.git main
git branch 2026-12-28 origin/2026-12-28
new=$(git commit-tree FETCH_HEAD^{tree} -p 2026-12-28 -p FETCH_HEAD -m 'Import complete CESEDA tree and history')
git update-ref refs/heads/2026-12-28 "$new" 7047a419a8ad1daf6eadb08d5c9fcb447c8cd04d
git diff --exit-code FETCH_HEAD 2026-12-28
git merge-base --is-ancestor FETCH_HEAD 2026-12-28
git push origin 2026-12-28
```

Les deux contrôles ont réussi : arbres identiques et historique source
accessible depuis la nouvelle branche. Le push a échoué faute
d'authentification Git dans l'environnement ChatGPT. L'API GitHub ne peut
pas non plus référencer directement l'arbre d'un autre dépôt. La branche
distante existe, mais l'import y reste à publier depuis un client Git
authentifié.

Le journal sur `main` utilise une section Markdown de premier niveau par
entrée horodatée, de la plus récente à la plus ancienne. Les horaires sont
en heure locale.
