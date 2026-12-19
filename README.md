# Lab 3 — Fusion de deux branches Git

Les deux branches créent indépendamment `greetA.sh`. La fonction `greet` réunit les deux messages en une seule salutation.

## Vérifier le résultat dans Git Bash

```bash
./greetA.sh       # Bonjour depuis feature A et B!
./test_greet.sh
git log --graph --oneline --all
```

## Reproduire le travail dans un répertoire neuf

Chaque bloc reprend le précédent. Les commentaires indiquent les fichiers à créer ou modifier avant de les ajouter à Git.

### 1. Préparer la branche stable

```bash
git init -b main git-advanced-lab   # Créer le dépôt avec main comme branche stable
cd git-advanced-lab
git config user.name "Votre Nom"    # Identifier les commits de ce projet
git config user.email "votre-adresse@example.com"
echo "# Lab 3 — git-advanced-lab" > README.md
echo '*.sh text eol=lf' > .gitattributes  # Conserver les fins de ligne Bash sous Windows
git add README.md .gitattributes
git commit -m "docs: initialiser le README et fixer les fins de ligne Bash"
git switch -c develop   # Isoler le travail d’intégration
```

### 2. Partir du même commit pour les deux variantes

```bash
git switch -c feature-A
# Dans greetA.sh, faire afficher « Bonjour depuis feature A! » par greet
git add --chmod=+x greetA.sh   # Enregistrer le droit d’exécution
git commit -m "feat: ajouter le message de feature-A"
git switch -c feature-B develop   # Repartir de develop sans la première variante
# Dans greetA.sh, faire afficher « Bonjour depuis feature B! » par greet
git add --chmod=+x greetA.sh
git commit -m "feat: ajouter le message de feature-B"
git switch develop
git merge --no-ff feature-A -m "merge: intégrer feature-A"  # Garder un commit de fusion
git merge feature-B   # Déclencher le conflit
git status --short
cat greetA.sh       # Examiner les versions entre les marqueurs
```

### 3. Résoudre et tester

Git indique `AA greetA.sh` car les deux branches ont ajouté le fichier. La résolution `f1bc244` remplace les deux lignes concurrentes par `echo "Bonjour depuis feature A et B!"`. La condition sur `BASH_SOURCE` permet de charger la fonction avec `source` sans afficher de message supplémentaire.

```bash
# Retirer les marqueurs et appliquer la résolution visible dans le script final
git add --chmod=+x greetA.sh
git diff --cached --check    # Détecter les marqueurs oubliés
git commit -m "fix: combiner les deux messages et résoudre le conflit"
# Créer le script de test fourni dans ce dépôt
bash -n greetA.sh            # Contrôler la syntaxe Bash
bash -n test_greet.sh
./test_greet.sh              # Comparer les sorties aux textes attendus
git add --chmod=+x test_greet.sh
git commit -m "test: vérifier les fonctions et les scripts exécutables"
git add README.md           # Enregistrer ce compte rendu
git commit -m "docs: expliquer les commandes et la résolution"
```

### 4. Publier et examiner les changements

Créer un dépôt GitHub vide du même nom et adapter le compte dans la commande suivante.

```bash
git remote add origin "https://github.com/VOTRE_COMPTE/$(basename "$PWD").git"
git push -u origin main   # Publier la branche stable en premier
git push -u origin --all  # Publier develop et les deux branches de fonctionnalité
git branch -vv            # Contrôler le suivi des branches
git diff --check main develop
git diff --stat main develop
```

Dans GitHub, ouvrir une Pull Request de `develop` vers `main`. Relire les scripts et les résultats des tests. Choisir **Create a merge commit** pour conserver les deux historiques. Après la fusion, vérifier la copie locale.

```bash
git switch main
git pull --ff-only origin main  # Récupérer le commit créé par GitHub
git diff --exit-code develop main  # Une sortie vide indique des fichiers identiques
git status --short              # Vérifier que le répertoire est propre
git log --graph --oneline --all # Retrouver les branches et les fusions
```
