# SIG_projet_M1_MIASHS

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