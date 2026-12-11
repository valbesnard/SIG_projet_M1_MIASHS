# Spatial Statistics - Relations internationales de la France de 1959 à 2017

## Présentation

Ce projet de M1 MIASHS en Spatial Statistics propose une analyse des données des déplacements des présidents et premier ministre français sur la période de 1959 à 2017 pour observer les relations internationales de la France.

Pour la réalisation de ce projet, le jeu de donnée suivant a été utilisé : [Déplacements des présidents de la République et des premiers ministres depuis 1945](https://www.data.gouv.fr/datasets/deplacements-des-presidents-de-la-republique-et-des-premiers-ministres-depuis-1945)

Le projet a été réalisé par Valentin BESNARD et Alec DE BONET D’OLEON.

## Pré-requis

### Git

- [Installation pour windows](https://git-scm.com/install/windows)
- [Installation pour Linux](https://git-scm.com/install/linux)

### R

Miroirs officiels d'installation de R en France :

- https://pbil.univ-lyon1.fr/CRAN/
- https://mirror.ibcp.fr/pub/CRAN/
- https://cran.asnr.fr/

Liste complète des miroirs :

- https://cran.r-project.org/mirrors.html 

### Packages R

Pour l'installation de l'ensemble des librairies utilisés, la commande a saisir dans la console de RStudio est la suivante :

```r
install.packages(c(
  "sf",
  "tidyverse",
  "terra",
  "spData",
  "dplyr",
  "ggplot2",
  "ggrepel",
  "countrycode"
))
```

## Récupération du projet

Dans un terminal, se positionner dans le dossier où le projet doit être placer.

```sh
git clone https://github.com/valbesnard/SIG_projet_M1_MIASHS.git
```

## Rendu du projet

Les rendus généré sont retrouvable dans le dossier `rendu.d`.

Pour regénérer les rendus, dans RStudio, ouvrir le fichier `main.qmd` > `Render`.