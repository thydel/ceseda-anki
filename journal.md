# 2026-12-28T21:24+01:00

Clôture de la tâche [json-001](tasks/json-001.md) : production et contrôles
validés par Thierry. Le registre est mis à jour. La directive
[task.md](agents/common/task.md) impose désormais cette mise à jour à
chaque clôture.

## Publication sur main

Thierry effectue la fusion. Depuis le worktree B, récupérer les corrections,
puis versionner le JSON validé (s'il ne l'est pas déjà). Le CSV est généré
par `make deck` et n'a pas besoin d'être versionné.

```sh
git pull --ff-only
git add out/ceseda.{json,csv}
git commit -m "Versionner le corpus JSON validé et le deck"
git push
```

Depuis le worktree principal, sur `main`, avec un arbre de travail propre :

```sh
git pull --ff-only
git fetch origin
git merge origin/2026-12-28-b
```

Les deux branches ont modifié le début du journal. Un conflit sur
`journal.md` est donc attendu ; le journal de B reprend aussi l'entrée
spécifique à main du 28 décembre à 21:04. Si le journal est le seul fichier
en conflit et qu'aucune nouvelle entrée n'a été ajoutée sur main, reprendre
sa version de B pour conserver toutes les entrées :

```sh
git diff --name-only --diff-filter=U
git restore --source=MERGE_HEAD --staged --worktree journal.md
git commit --no-edit
```

Si d'autres conflits ou entrées apparaissent, les examiner avant de valider.
Une fois la fusion terminée :

```sh
git push
```

# 2026-12-28T21:19+01:00

Première génération intégrale du deck : `make deck` produit le CSV depuis
le JSON existant, sans réinterroger SQLite. L'ancienne présentation du recto
et les tags hiérarchiques sont repris. Le verso commence par le lien
Légifrance, suivi du HTML d'origine sans troncature ni résumé.

Test sur l'ancien corpus complet : 2 498 fiches, trois colonnes par ligne
CSV logique, contenu HTML vérifié à l'identique après le lien, y compris
l'annexe 10. L'import et l'affichage dans Anki restent à tester par Thierry
sur le nouveau JSON. Voir le [README](README.md#production-du-deck).

# 2026-12-28T21:04+01:00

Création de la branche de travail `2026-12-28-b` depuis `main`, pour la tâche
[json-001](tasks/json-001.md). Depuis la racine du clone principal, créer le
worktree voisin associé à la nouvelle branche distante :

```sh
git fetch origin && git worktree add --track -b 2026-12-28-b ../ceseda-anki-2026-12-28-b origin/2026-12-28-b
```

# 2026-12-28T21:02+01:00

Ouverture explicite de la tâche [json-001](tasks/json-001.md) dans le
[registre](tasks.md). Produire le JSON depuis la base SQLite existante,
sans modifier l'espace LEGI. La production sera lancée par Thierry ; la
branche de travail retenue est `2026-12-28-b`, issue de `main`. Première version du deck sans troncature.

# 2026-12-28T21:00+01:00

Reprise à l'identique du SQL d'extraction dans `src/ceseda.sql`. La procédure
de production du JSON intégral est documentée dans le README : lecture seule
de la base SQLite, conversion du chemin en tableau par jq, conservation du HTML
et des notes. Suppression du besoin de textualiser les articles.

Le filtre jq a été vérifié sur un exemple et sur une entrée vide. La base LEGI
n'est pas disponible ici : Thierry rejouera l'extraction complète.
La troncature HTML éventuelle reste une étape de fabrication du deck.

# 2026-12-28T20:51+01:00

Reprise de la procédure historique d'installation de legi.py, récupération
des archives de la DILA, construction et mise à jour de la base SQLite dans
[LEGI.md](LEGI.md). L'espace de travail reste indépendant du dépôt Git,
avec `/data/legi` par défaut. Les commandes proviennent des travaux
précédents sous Debian 12 ; aucun téléchargement ni nouvel import effectué.

# 2026-12-28T20:45+01:00

Les sections du dialogue écrit suivent désormais la même convention que le
journal : horodatage ISO 8601, section la plus récente en tête. L'agent lit
le début du dialogue en priorité. Les tâches explicites utilisent le registre
`tasks.md` et, si nécessaire, leurs propres journaux dans `tasks/`, régis
par la convention commune du journal.

# 2026-12-28T20:41+01:00

Rénovation des directives pour les agents à partir de la branche importée
`2026-12-28-a` : un point d'entrée `AGENTS.md` et quatre modules communs
(dialogue, Markdown, journal, tâches). Le travail ordinaire ne crée plus
de tâche ; les tâches sont explicites, le journal garde les traces utiles.

Thierry choisit de conserver ce socle sur `main`, à lire et appliquer aux
branches de travail sans le recopier systématiquement dans celles-ci. Les instructions propres aux anciens traitements
CESEDA ne sont pas reprises : le nouveau deck sera produit sans LLM.

# 2026-12-28T20:31+01:00

## Import simplifié

L'import précédent a introduit un commit de fusion à deux parents pour
rattacher les deux historiques. Ce rattachement ne répondait pas à un besoin
exprimé et a inutilement compliqué l'opération.

Depuis le clone de `ceseda-anki` resté sur `main`, importer directement
le `main` de `ceseda` sous un nouveau nom et publier la branche :

```sh
git fetch https://github.com/thydel/ceseda.git main:refs/heads/2026-12-28-a && git push -u origin 2026-12-28-a
```

Le refspec `main:refs/heads/2026-12-28-a` indique la branche source et la
branche locale de destination. Le push ne s'exécute que si le fetch réussit ;
`-u` configure le suivi de la branche distante.

Les deux historiques restent indépendants. La fusion ultérieure avec
`main` nécessite donc un traitement explicite ; cette limite est acceptable
pour notre usage, dans lequel `main` ne reçoit que des états consolidés.

Conserver la branche précédente, `2026-12-28`, pour comparer les deux
approches. La commande simplifiée reste à tester par Thierry.

## Principe de travail

Commencer par la solution la plus simple, expliciter ses limites et ne
complexifier que si elles sont inacceptables pour le besoin réel.

# 2026-12-28T20:22+01:00

Thierry a publié la branche `2026-12-28` (commit `38a74b8a`). Vérification
sur GitHub : les deux parents sont bien `7047a419` et `f5c3a222`, et l'arbre
est identique à celui de CESEDA (`4aba8625`). Import terminé ; ne pas relancer
le premier bloc pour cette branche. Les contrôles ont été rendus explicites
pour permettre une exécution ligne par ligne.

## Import de la branche et de son historique

Procédure d'import depuis un clone existant de `ceseda-anki`.
 Rester sur `main` ; la branche datée ne doit pas être ouverte
dans un autre worktree. Aucun hash n'est inscrit en dur.

Exécuter depuis la racine du dépôt. Le sous-shell s'arrête à la première
erreur et n'affecte pas les options du shell interactif. En exécution ligne
par ligne, s'arrêter dès qu'une commande échoue ou affiche ERREUR.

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
test "$old" = "$(git rev-parse "origin/$branch")" && echo "OK : branches synchronisées" || { echo "ERREUR : branches différentes" >&2; false; }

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
git diff --exit-code "$source" "$branch" && echo "OK : arbres identiques" || { echo "ERREUR : arbres différents" >&2; false; }

# Vérifier que l'intégralité de l'historique source est accessible.
git merge-base --is-ancestor "$source" "$branch" && echo "OK : historique source conservé" || { echo "ERREUR : historique incomplet" >&2; false; }

# Publier uniquement la branche datée, sans modifier main ni forcer le push.
git diff --quiet "$source" "$branch" && git merge-base --is-ancestor "$source" "$branch" && git merge-base --is-ancestor "$old" "$branch" && git push origin "$branch" || { echo "ERREUR : contrôle ou push en échec" >&2; false; }
)
```

Le script ne bascule pas le répertoire de travail sur la branche importée.

## Création du worktree parallèle

Après l'import, depuis la racine du clone resté sur `main` :

```sh
# Désigner la branche de travail existante.
branch=2026-12-28

# Extraire cette branche dans un répertoire voisin, sans créer de branche.
git worktree add "../ceseda-anki-$branch" "$branch"

# Vérifier les chemins et les branches des arbres de travail.
git worktree list
```

Les deux répertoires sont côte à côte : `ceseda-anki/` contient `main`,
`ceseda-anki-2026-12-28/` contient la branche datée. Ils partagent les objets
et l'historique Git, mais ont chacun leur arbre de travail et leur index.

# 2026-12-28T20:15+01:00

La procédure d'import a été adaptée à un clone existant, avec les hashes
calculés dynamiquement et chaque commande commentée. Les contrôles locaux
ont réussi. La version courante est présentée dans la section précédente.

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
