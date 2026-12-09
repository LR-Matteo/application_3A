# Prix de l'immobilier en petite couronne parisienne

Prédiction du prix au m² des logements vendus en 2022 à Paris et dans
les départements de la petite couronne (92, 93, 94), à partir des
données DVF enrichies par des données socio-économiques (Filosofi).

Exercice fil rouge du cours de "Mise en production de projets de data science" (ENSAE), guidé sur https://ensae-reproductibilite.github.io/website/chapters/application.html

## Utilisation

Créer l'environnement virtuel à partir du `pyproject.toml` et du `uv.lock` avec [`uv`](https://docs.astral.sh/uv/):

```bash
uv sync
```

Pour pouvoir utiliser ce projet, il
est recommandé de créer un fichier `.env`
ayant la structure suivante:

```yaml
JETON_API="####" #renseigner la valeur pertinente
```

<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7f6eb6d7e6a2f8a9f75001f22d1f401100eb60b8
Lancer ensuite l'entraînement du modèle, qui sauvegarde le modèle dans `model.skops`:

```bash
uv run train.py
```
<<<<<<< HEAD

## API

Une fois le modèle entraîné, lancer l'API:

```bash
uv run uvicorn app.api:app
```

Elle estime le prix au m² d'un logement à partir de son adresse (Paris et
petite couronne uniquement). La documentation interactive est disponible sur
http://127.0.0.1:8000/docs. Exemple:

```bash
curl -G "http://127.0.0.1:8000/predict" \
  --data-urlencode "adresse=12 rue de Paris 93100 Montreuil" \
  --data-urlencode "type_local=Appartement" \
  -d surface=65 -d nombre_pieces=3
```
=======
=======
Lancer ensuite la chaîne de traitement:

```bash
uv run main.py
```
<<<<<<< HEAD
>>>>>>> 198b50e5732e291948b72de036729055f91fee1c
>>>>>>> 7f6eb6d7e6a2f8a9f75001f22d1f401100eb60b8

## Contribuer

Avant chaque _commit_, un _hook_ `pre-commit` vérifie le code avec `ruff`
(_linter_ et _formatter_). Pour l'activer dans votre copie du dépôt:

```bash
uvx pre-commit install
```
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
>>>>>>> c1bd1c6055c0b12f11ca1c2bc003579b1a0f10e0
>>>>>>> 198b50e5732e291948b72de036729055f91fee1c
>>>>>>> 7f6eb6d7e6a2f8a9f75001f22d1f401100eb60b8

## Sources utilisées

* Données DVF récupérées et simplifiées de https://www.data.gouv.fr/datasets/demandes-de-valeurs-foncieres
* Données carroyées Filosofi: https://www.data.gouv.fr/datasets/revenus-pauvrete-et-niveau-de-vie-donnees-carroyees-2019-et-2021-dispositif-fichier-localise-social-et-fiscal-filosofi
* Données agrégées Filosofi récupérées depuis l'API Melodi de l'Insee





[![Python package](https://github.com/LR-Matteo/application_3A/actions/workflows/test.yaml/badge.svg)](https://github.com/LR-Matteo/application_3A/actions/workflows/test.yaml)
