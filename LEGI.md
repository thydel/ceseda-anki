# Construire et mettre à jour legi.sqlite

Procédure reconstituée à partir des opérations réalisées sous Debian 12 en
décembre 2026 avec [legi.py](https://github.com/Legilibre/legi.py). Elle
n'a pas été rejouée pour ce nouveau dépôt.

Les archives et la base occupent plusieurs gigaoctets. Les conserver dans
un dossier accessible en écriture, hors du dépôt Git, sur un volume
suffisamment dimensionné. Par défaut : `/data/legi`.

## Installation initiale

Installer les outils système et les dépendances nécessaires, notamment
pour la compilation du module Python Hunspell.

```sh
sudo apt install git wget python3-venv python3-dev build-essential libarchive13 hunspell hunspell-fr libhunspell-dev sqlite3
```

Le nom des paquets est celui de Debian 12 ; Debian 13 n'a pas été testé
avec cette procédure.

Préparer l'espace de travail (le dossier doit être accessible à l'utilisateur) :

```sh
export LEGI_WORK="${LEGI_WORK:-/data/legi}"
mkdir -p "$LEGI_WORK/tar"
df -h "$LEGI_WORK"
```

Cloner la version courante de legi.py, créer un environnement Python isolé
et installer ses dépendances :

```sh
cd "$LEGI_WORK"
git clone https://github.com/Legilibre/legi.py.git
cd legi.py
# Révision utilisée lors du premier import : 3f29cf3640a6f837fdd83f7ab6d5661aac1d470d
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

## Récupération des archives

Télécharger le stock global et les mises à jour successives depuis la DILA,
sans décompresser les archives :

```sh
cd "$LEGI_WORK/tar"
wget -r -l1 -np -nd -nc -A '*.tar.gz,*.pdf' https://echanges.dila.gouv.fr/OPENDATA/LEGI/
```

- `-r -l1 -np` : suivre les liens directs, sans remonter au dossier parent.
- `-nd` : déposer les fichiers dans le dossier courant.
- `-nc` : ne pas retélécharger un fichier dont le nom existe déjà.
- `-A` : ne retenir que les archives et les PDF de documentation.

Conserver les noms d'origine du stock et des incréments. Après une
interruption du téléchargement, contrôler le fichier suspect avec
`gzip -t`, puis déplacer hors de `tar/` toute archive incomplète avant de
relancer Wget : `-nc` ne vérifie pas l'intégrité des fichiers présents.

## Import dans SQLite

```sh
cd "$LEGI_WORK/legi.py"
.venv/bin/python -u -m legi.tar2sqlite ../legi.sqlite ../tar
sqlite3 -readonly ../legi.sqlite "SELECT value FROM db_meta WHERE key='last_update'"
```

Le premier argument désigne la base SQLite à créer ou actualiser ; le second,
le répertoire des archives. `-u` affiche les messages Python sans tampon.
L'importateur traite les archives compressées et les listes de suppressions ;
aucune extraction manuelle des XML n'est requise.

La dernière commande affiche le repère du dernier import. Comparer ce
repère à celui de la dernière archive attendue.

## Mises à jour ultérieures

Relancer seulement la récupération des archives puis l'import SQLite.
L'importateur utilise le repère `last_update` pour ignorer les archives
déjà traitées. Un nouveau stock global peut entraîner une reconstruction
de la base : vérifier l'espace disponible avant l'import.

Le résultat se trouve dans `$LEGI_WORK/legi.sqlite`.

## Référence historique

Le premier import du 18 décembre 2026, effectué avec la révision indiquée
en commentaire ci-dessus,
a duré 3 h 52 min 46 s, pour 150 628 textes, jusqu'au repère
`20261217-214803`. Ce repère est historique, pas un résultat attendu d'un
nouvel import. Les archives disponibles aujourd'hui et la version courante de legi.py
peuvent différer de celles utilisées alors.

Voir le [journal initial](https://github.com/thydel/ceseda/blob/main/2026-12-19-chatgpt.md)
et la [reconstitution de l'installation](https://github.com/thydel/ceseda/blob/main/2026-12-21-chatgpt.md).
