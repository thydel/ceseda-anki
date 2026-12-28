# 2026-12-28T20:15+01:00

Thierry effectue lui-même l'import et le push depuis son clone existant de
`ceseda-anki`. Rester sur `main` ; la branche datée ne doit pas être ouverte
dans un autre worktree. Aucun hash n'est inscrit en dur.

Exécuter le bloc depuis la racine du dépôt. Le sous-shell s'arrête à la
première erreur et n'affecte pas les options du shell interactif.

```sh
(
# Arrêter la procédure dès qu'une commande échoue.
set -e

# Désigner la branche de travail.
branch=2026-12-28

# Actualiser les références du dépôt de destination.
git fetch origin

# Créer la branche locale si elle n'existe pas déjà.
git show-ref --verify --quiet "refs/heads/$branch" || git branch --track "$branch" "origin/$branch"

# Mémoriser le hash de départ de la branche locale.
old=$(git rev-parse "refs/heads/$branch")

# Vérifier que la branche locale correspond à la branche distante.
test "$old" = "$(git rev-parse "origin/$branch")"

# Rapatrier l'historique de ceseda/main, sans modifier les fichiers locaux.
git fetch https://github.com/thydel/ceseda.git main

# Mémoriser le hash du dernier commit récupéré.
source=$(git rev-parse FETCH_HEAD)

# Créer un commit à deux parents, avec exactement l'arbre de ceseda.
# Le premier parent est l'ancien état local ; le second, la tête de ceseda.
new=$(git commit-tree "$source^{tree}" -p "$old" -p "$source" -m 'Import complete CESEDA tree and history')

# Déplacer la branche seulement si elle pointe toujours sur le hash initial.
git update-ref "refs/heads/$branch" "$new" "$old"

# Vérifier que les fichiers importés sont identiques à ceux de ceseda.
git diff --exit-code "$source" "$branch"

# Vérifier que l'intégralité de l'historique source est accessible.
git merge-base --is-ancestor "$source" "$branch"

# Publier uniquement la branche datée, sans modifier main ni forcer le push.
git push origin "$branch"
)
```

Le commit de fusion et les contrôles ont été retestés localement avec les
hashes calculés dynamiquement. Le push reste à effectuer par Thierry.
Le script ne bascule pas le répertoire de travail sur la branche importée.

# 2026-12-28T20:03+01:00

- Initialisation de `main` avec le README du projet (commit `7047a419`).
- Création de la branche de travail `2026-12-28` à partir de ce commit.
- Import local de l'arbre et des 182 commits de `thydel/ceseda/main`
  (commit source `f5c3a22286a7ce0c0264888b0c65cf89779d83e8`).

L'import utilise un commit à deux parents : le premier commit du nouveau
dépôt et la tête de l'ancien dépôt. Son arbre est celui de l'ancien dépôt.
Ainsi, le README initial demeure dans l'historique et aucun commit de
l'ancien dépôt n'est perdu.

La procédure initialement testée est reprise et commentée dans l'entrée
plus récente ci-dessus.

Les deux contrôles ont réussi : arbres identiques et historique source
accessible depuis la nouvelle branche. Le push a échoué faute
d'authentification Git dans l'environnement ChatGPT. L'API GitHub ne peut
pas non plus référencer directement l'arbre d'un autre dépôt. La branche
distante existe, mais l'import y reste à publier depuis un client Git
authentifié.

Le journal sur `main` utilise une section Markdown de premier niveau par
entrée horodatée, de la plus récente à la plus ancienne. Les horaires sont
en heure locale.
