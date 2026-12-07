# Blue Hive Service On Top — première version

Ce dossier contient uniquement le fichier modifié, pas une installation complète.

## Installation (Windows)

1. Décompressez l'archive `natro patch 07 12 2026.zip` dans un dossier.
2. Fermez complètement le macro et sauvegardez votre dossier et vos réglages.
3. Copiez les dossiers `submacros`, `Extensions`, `lib` et `Assets` de ce dossier BlueHive dans le dossier décompressé, en remplaçant les fichiers correspondants. L’archive `BlueHive-a-tester.zip` contient déjà ces fichiers et peut être décompressée directement.
4. Lancez `START.bat`.

## Configurations

Le bouton **Config** ouvre les presets. Entrez un nom et cliquez **Create New** : le fichier `.ini` est enregistré dans le dossier `Configs` à la racine du macro. Envoyez ce fichier à une personne qui utilise la même version ; elle peut le placer dans son propre dossier `Configs`, puis le sélectionner et cliquer **Load Preset**. Fermez et rouvrez la fenêtre Config pour actualiser la liste. Le bouton Export copie également une version filtrée du fichier dans le presse-papiers.

La création filtre notamment les liens, les clés de serveurs privés et les données Discord ; la section Status entière est exclue par prudence. Lors du chargement, ces données ne remplacent pas les valeurs locales. Les extensions non standard peuvent stocker des données sous des noms inattendus : **vérifiez le contenu du fichier avant tout partage**. Les réglages non sélectionnés dans la fenêtre Config ne sont pas enregistrés.

Les anciens presets restent dans `settings/presets` : ils ne sont pas migrés automatiquement et peuvent contenir des informations privées. Ne les partagez pas directement.

## État

Le titre et le système de configs sont une première étape. L'interface n'a pas encore été refaite dans le style de la capture. Cette version n'a pas pu être exécutée ni validée sous Windows dans cet environnement ; faites un essai sur une copie avant utilisation.

## Interface à tester

La fenêtre dispose maintenant d'une barre de navigation violette à gauche qui ouvre les onglets existants ; les boutons du macro et tous les réglages existants restent dans le panneau principal. C'est une adaptation fonctionnelle progressive, **pas encore une reproduction complète de la maquette** : les contrôles Windows du panneau principal et les fenêtres secondaires conservent leur apparence d'origine. Vérifiez notamment la navigation, les champs, les raccourcis F1/F2/F3, les Extensions, l'onglet Advanced et la sauvegarde/chargement des configs.

### Éditeur Gather (nouvelle étape)

Cliquez sur **Gather** dans la barre violette pour ouvrir le nouvel éditeur. Choisissez Field 1, 2 ou 3, modifiez les options et cliquez **Apply changes** avant de changer de champ. L'éditeur appelle les fonctions de sauvegarde du macro existant. **Advanced Gather settings** ouvre l'onglet d'origine pour les autres options. Les modifications sont bloquées lorsque le champ d'origine est verrouillé. Cette fenêtre et les autres pages restent à valider sous Windows ; la refonte de l'ensemble de l'interface n'est pas terminée.

### Nouvelle disposition générale

La fenêtre principale est agrandie, tous les onglets existants utilisent la même zone de contenu redimensionnée, et les boutons Start/Pause/Stop/Config sont placés en bas de la barre violette. Les contrôles d'origine et leurs fonctions sont conservés. Ce redimensionnement est expérimental : vérifiez notamment que les contrôles ne se chevauchent pas, que les champs et flèches restent utilisables, et que les onglets Extensions et Advanced s'affichent correctement. Les contrôles eux-mêmes et les fenêtres secondaires n'ont pas encore tous le style sombre de la maquette.

### Palette sombre

La zone principale, les libellés et contrôles pris en charge, ainsi que les fenêtres Config et Gather rapide utilisent une palette sombre violette. Les listes et boutons natifs Windows peuvent conserver leur style système. Les autres fenêtres secondaires ne sont pas encore toutes adaptées. Le rendu, l'ordre des éléments et l'accessibilité restent à vérifier sous Windows.

### Fenêtres supplémentaires

La palette sombre est aussi appliquée aux fenêtres natives de réglages supplémentaires et aux fenêtres des extensions Field Following, Reconnect Sync et Mondo Hop. Les outils utilisant leur propre dessin (notamment Auto-Jelly, Discord et StatMonitor), ainsi que certains boutons et listes Windows, conservent leur rendu existant. La refonte complète fidèle à la maquette n’est pas encore achevée ; cette version reste non validée sous Windows.

### Palette des outils et fond

La fenêtre principale comprend un fond discret en nid d’abeille. Auto-Jelly et l’éditeur Discord utilisent désormais des accents violets ; StatMonitor utilise un thème violet par défaut dans cette archive. Si vous copiez les fichiers individuellement, copiez aussi `Assets/bluehive/panel.bmp` ; le fichier `settings/statmonitor_theme.ini` est facultatif et remplace votre thème StatMonitor existant : sauvegardez-le avant de le copier. Les outils, boutons et fenêtres ne sont pas tous reconstruits comme sur la maquette ; l’ensemble demeure à valider sous Windows.

### Boutons violets

Les boutons texte classiques des fenêtres adaptées sont dessinés en violet, tout en conservant les contrôles et événements d'origine. Les cases, boutons image et listes restent des contrôles Windows. Le dessin des boutons est expérimental et n'a pas été validé sous Windows.

### Outils autonomes

L’éditeur de thème StatMonitor et les fenêtres Planter Timers utilisent désormais également la palette violette. Ces outils tournent dans des processus séparés et utilisent `lib/BlueHiveStandaloneTheme.ahk`. Le résultat doit encore être vérifié sous Windows, notamment les contrôles des onglets et les couleurs de lisibilité.
