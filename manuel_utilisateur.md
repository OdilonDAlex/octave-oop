# Manuel Utilisateur - Projet Octave

Bienvenue dans le manuel utilisateur de notre projet de traitement d'images sous Octave. Ce document a pour but de présenter le fonctionnement de l'application, ainsi que les choix techniques et architecturaux qui ont guidé son développement.

Notre objectif était de dépasser les standards habituels des scripts Octave pour proposer une application structurée, moderne et orientée objet.

---

## 1. Architecture du Projet (Clean Architecture)

Pour garantir la maintenabilité et l'évolutivité du code, nous avons opté pour une architecture modulaire stricte, inspirée du modèle MVC (Modèle-Vue-Contrôleur).

L'organisation des fichiers reflète cette séparation des responsabilités :
*   **Models** : Contient la logique métier et les algorithmes de traitement d'image.
*   **Views** : Regroupe l'ensemble des composants de l'interface graphique.
*   **Controllers** : Assure la liaison entre les interactions utilisateur et la logique métier.

![Architecture du projet](images/architecture_folders.png)
> *L'arborescence du projet montrant les dossiers `models`, `views`, et `controllers`.*

Cette approche, souvent qualifiée de **Clean Architecture**, permet de modifier une partie du système (comme l'interface) sans impacter le reste (comme les algorithmes de calcul).

---

## 2. Expérience Utilisateur (UX) et Interface

L'interface utilisateur a été entièrement repensée pour offrir une expérience fluide et agréable, loin de l'austérité classique des interfaces MATLAB/Octave par défaut.

Nous avons implémenté un **Thème Sombre (Dark Mode)** pour un confort visuel accru et une esthétique plus contemporaine.

![Interface sombre](images/main_window_dark.png)
> *La fenêtre principale de l'application avec le thème sombre activé.*

Pour pallier les limitations graphiques natives d'Octave, nous avons développé nos propres composants d'interface, notamment des conteneurs personnalisés. Cela nous a permis de créer une mise en page réactive et intuitive pour l'utilisateur.

![Composant personnalisé](images/custom_ui_element.png)
> *Zoom sur un élément d'interface montrant le design soigné.*

---

## 3. Programmation Orientée Objet (OOP)

Ce projet se distingue par son utilisation extensive de la Programmation Orientée Objet. Plutôt que de multiplier les scripts procéduraux, nous avons structuré le code autour de **Classes**.

Chaque fonctionnalité de traitement est encapsulée dans un objet dédié. Par exemple, chaque filtre hérite d'une classe parente, ce qui standardise le code et facilite l'ajout de nouveaux filtres à l'avenir.

![Définition de classe](images/code_class_def.png)
> *Extrait de code montrant la définition d'une classe (ex: `classdef ImageProcessor`).*

Cette structure rigoureuse démontre qu'il est possible de développer des applications logicielles robustes et modernes, même dans un environnement comme Octave.

---

## 4. Fonctionnalités Clés

L'application regroupe un ensemble d'outils performants pour l'analyse et le traitement d'images.

### Filtres et Transformations
Le panneau latéral gauche donne accès à une variété d'outils : ajustement de la luminosité et du contraste, application de filtres de flou, détection de contours, etc. L'application des effets est immédiate et intuitive.

![Menus Filtres et Transformations](images/filters_transformations_menu.png)
> *Les menus "Filtres" et "Transformations" ouverts.*

### Analyses et Spectres
Pour une analyse fréquentielle de l'image, l'application propose des outils basés sur la Transformée de Fourier. Vous pouvez visualiser le **Spectre de Magnitude** et le **Spectre de Phase** pour comprendre la composition fréquentielle de l'image.

![Visualisation du spectre](images/spectrum_visualization.png)
> *Visualisation du spectre de magnitude.*

---

## 5. Démonstration : Visualiser le Spectre de Magnitude

Pour illustrer la simplicité d'utilisation de l'application, voici un guide étape par étape pour visualiser le spectre de magnitude d'une image.

### Étape 1 : Lancer l'application
Ouvrez votre terminal (Invite de commande ou PowerShell) et naviguez vers le dossier du projet. Lancez l'application avec la commande :
```bash
octave main.m
```
L'interface principale s'ouvre.

> **Note importante** : Assurez-vous que l'exécutable `octave` est bien ajouté à la variable d'environnement **PATH** de votre système. Si ce n'est pas le cas, vous devrez renseigner le chemin complet vers l'exécutable (ex: `"C:\Program Files\GNU Octave\Octave-x.x.x\mingw64\bin\octave-cli.exe" main.m`).

![Lancement de l'application](images/demo_step1_launch.png)
> *Fenêtre de commande avec l'application lancée.*

### Étape 2 : Importer une image
Cliquez sur le menu **Fichier** en haut à gauche, puis sélectionnez **Importer**. Choisissez une image depuis votre ordinateur.

![Importation d'image](images/demo_step2_import.png)
> *Menu d'importation de fichier.*

### Étape 3 : Naviguer vers les Analyses
Utilisez la **barre de navigation en bas** de l'écran pour changer de vue. Cliquez sur l'onglet correspondant aux **Analyses** (ou "Spectres").

![Navigation](images/demo_step3_nav.png)
> *Barre de navigation en bas avec l'onglet sélectionné.*

### Étape 4 : Générer le Spectre
Dans le panneau des outils, localisez et cliquez sur le bouton **Spectre de Magnitude**. Une nouvelle fenêtre s'ouvrira affichant le résultat de la Transformée de Fourier.

![Résultat du spectre](images/demo_step4_result.png)
> *Résultat du spectre de magnitude.*

---

Nous espérons que ce manuel vous permettra d'apprécier la qualité technique et ergonomique de ce projet.
