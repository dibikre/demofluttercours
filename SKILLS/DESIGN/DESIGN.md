# DESIGN.md : « Soleil et forêt »

- Ce design s’applique à toutes les pages, existantes et nouvelles.
- Il l’emporte sur toute capture ou image de référence.
- Utiliser uniquement les couleurs, styles et tailles de ce fichier.
- Les tailles sont en pixels logiques (dp).

## 1. Identité

Une application d’étudiant claire, vive et chaleureuse.
Sa signature est un **soleil jaune** posé sur le bord bas de l’en-tête vert, qui se couche quand on fait défiler la page.
C’est le seul décor. Tout le reste est calme et lisible.

## 2. Couleurs

| Nom | Code | Usage |
|---|---|---|
| Forêt | #0F3D2E | En-têtes, messages, icônes actives |
| Vert | #176B45 | Boutons, liens, icônes, champ actif |
| Vert clair | #E2F3E7 | Élément sélectionné, badges, onglets |
| Soleil | #FFC83D | Soleil, indicateur de navigation, accents |
| Fond | #F4F7F3 | Fond des pages |
| Surface | #FFFFFF | Cartes, champs, menus |
| Texte | #14201B | Texte principal |
| Texte doux | #56645D | Texte secondaire |
| Contour | #DCE4DE | Bordures, séparateurs |
| Erreur | #B3261E | Erreurs, suppression |

- Le **dégradé forêt** va de Forêt (en haut à gauche) à Vert (en bas à droite). Il est réservé aux en-têtes et aux grandes cartes de mise en avant.
- Soleil n’est jamais une couleur de texte sur fond clair.
- Aucun violet, aucun texte bleu, aucun vert sur jaune.

## 3. Typographie

| Style | Police | Taille | Graisse |
|---|---|---|---|
| Affichage | Bricolage Grotesque | 44 | Extra-gras |
| Titre de page | Bricolage Grotesque | 28 | Gras |
| Titre de section | Bricolage Grotesque | 20 | Gras |
| Titre de carte | Figtree | 17 | Semi-gras |
| Bouton | Figtree | 16 | Semi-gras |
| Corps | Figtree | 16 | Normal, interligne 1,5 |
| Légende | Figtree | 13 | Moyen |

Titres alignés à gauche, sans libellés en majuscules.

## 4. Espacements et formes

| Espace | Taille |
|---|---|
| Marge de page | 20 sur mobile, 32 sur tablette |
| Entre deux cartes | 12 |
| Entre deux sections | 24 |
| Sous un titre de section | 12 |
| Intérieur d’une carte | 16 |
| Entre icône et texte | 12 |

- Arrondis : badge 12, champ et bouton 16, carte 24, menus 28, bas de l’en-tête 32.
- Ombre douce : Forêt à 8 %, flou 24, décalée de 8 vers le bas. Seulement pour ce qui est cliquable ou flottant.
- Carte non cliquable : bordure Contour de 1, sans ombre.
- Icônes : Material arrondies, taille 24 (32 dans une tuile). Jamais d’emoji.
- **Aucun fond décoratif derrière une icône** : ni pastille, ni carré, ni cercle. L’icône est posée directement sur la carte, le menu ou la barre, en Vert (blanc dans l’en-tête). Seul le bouton flottant garde son fond.

## 5. Positions

| Élément | Position | Taille |
|---|---|---|
| En-tête | En haut, toute la largeur | 168 sous la barre d’état, 64 après défilement |
| Retour ou menu | En haut à gauche, à 8 du bord | 48 × 48 |
| Actions de page | En haut à droite, 2 au plus | 48 × 48 |
| Titre de page | En bas à gauche de l’en-tête, à 20 des bords, en blanc | Deux lignes au plus |
| Soleil | À droite, à 16 du bord, à moitié caché sous le bas de l’en-tête | Diamètre 96 |
| Contenu | Sous l’en-tête | Marge de page |
| Bouton principal | En bas du contenu ou du formulaire | Toute la largeur, hauteur 52 |
| Bouton flottant | En bas à droite, à 16 du bord, au-dessus de la navigation | 56 × 56 |
| Barre de navigation | En bas, flottante | Marge 16, hauteur 72 |
| Message temporaire | Au-dessus de la navigation | Marge 16 |
| Boîte de dialogue | Au centre | Largeur 360 au plus |
| Feuille basse | Monte depuis le bas | Coins hauts de 28 |

## 6. Menus

### Barre de navigation

- Trois destinations : Accueil, Cours, Profil.
- Fond Surface, arrondi 28, ombre douce.
- Icône au-dessus, libellé en Légende en dessous.
- Actif : icône et libellé en Forêt, avec un trait Soleil arrondi de 20 × 3 sous le libellé.
- Inactif : Texte doux.
- Profil : photo ronde de 28, avec anneau Vert de 2 si actif.

### Menu latéral

- Largeur : 80 % de l’écran, 304 au plus. Coins droits de 28.
- En-tête de 180 en dégradé forêt : photo de 64, nom en Titre de section, classe en Légende, en blanc.
- Entrée : hauteur 56, marge latérale 12, arrondi 16, icône de 24 sans fond, texte en Corps.
- Entrée active : fond Vert clair, texte Forêt.
- Une nouvelle entrée s’ajoute à la fin de la liste.
- Le reste de l’écran est assombri avec Forêt à 40 %.

### Onglets et menus déroulants

- Onglets : hauteur 44, fond Vert clair ; onglet actif sur fond Surface, arrondi 12.
- Menu déroulant : fond Surface, arrondi 16, ombre douce, lignes de 48.

## 7. Composants

| Composant | Style | Taille |
|---|---|---|
| Bouton principal | Fond Vert, texte blanc | Hauteur 52 |
| Bouton secondaire | Contour Vert de 1,5, texte Vert | Hauteur 52 |
| Bouton texte | Texte Vert, sans fond | Hauteur 48 |
| Bouton de suppression | Fond Erreur, texte blanc | Hauteur 52 |
| Champ de saisie | Fond Surface, contour ; contour Vert de 2 si actif | Hauteur 56 |
| Carte | Fond Surface, arrondi 24 | Marge intérieure 16 |
| Ligne de liste | Carte : icône, titre, légende, chevron | Hauteur 72 au moins |
| Tuile | Carte : icône en haut, titre en bas, alignés à gauche | Hauteur 120 au moins |
| Icône de liste ou de tuile | Vert, sans fond | 24 en liste, 32 en tuile |
| Badge | Fond Vert clair, texte Forêt | Hauteur 28 |
| Case à cocher | Vert si cochée, arrondi 6 | 24 × 24 |
| Barre de progression | Fond Vert clair, remplissage Vert | Hauteur 8 |
| Message temporaire | Fond Forêt, texte blanc | Arrondi 16 |

## 8. Modèles de page

| Modèle | Disposition |
|---|---|
| Accueil | Message de bienvenue, puis tuiles sur 2 colonnes |
| Liste | Carte de résumé facultative, puis lignes de liste |
| Profil | Sans soleil, titre centré sur la ligne du bouton retour, photo de 112 centrée à cheval sur le bas de l’en-tête, puis sections |
| Formulaire | Champs empilés espacés de 16, bouton principal en bas |
| Tableau de bord | Grande carte en dégradé avec valeur en Affichage, puis petites tuiles |
| Outil | Résultat en haut en Affichage, touches de 64 espacées de 12 en bas |

## 9. Animations

| Moment | Effet | Durée |
|---|---|---|
| Appui | Réduction à 96 % avec ondulation, retour avec léger rebond | 120 ms, puis 250 ms |
| Ouverture de page | Fondu et glissement depuis la droite | 300 ms |
| Retour | Mouvement inverse | 250 ms |
| Changement d’onglet | Fondu et léger agrandissement | 250 ms |
| Tuile vers page | L’icône glisse vers l’en-tête | 300 ms |
| Première apparition d’une liste | Les éléments montent l’un après l’autre | 300 ms, décalage 40 ms |
| Case cochée, progression | Remplissage | 400 ms |
| Valeur qui change | Fondu vertical | 250 ms |
| Copie | L’icône devient une coche pendant 1,5 s | 250 ms |
| Menu latéral, feuille basse | Glissement | 250 ms |

- L’action répond immédiatement, sans attendre l’animation.
- Aucune animation en boucle, sauf le chargement.
- Respecter le réglage « réduire les animations » du téléphone.
- Vibration légère sur les actions principales.

## 10. États

- Chargement : formes grises qui imitent le contenu attendu.
- Vide : icône de 64, phrase courte et bouton d’action, centrés.
- Erreur : icône, cause et bouton « Réessayer », centrés.

## 11. Tablette et web

| Largeur d’écran | Navigation | Colonnes de tuiles | Largeur du contenu |
|---|---|---|---|
| Moins de 600 | Barre en bas | 2 | Toute la largeur |
| De 600 à 839 | Barre en bas | 3 | 720 au plus, centré |
| 840 et plus | Barre verticale à gauche | 4 | 960 au plus, centré |

Sur le web, un élément cliquable se soulève légèrement au survol.

## 12. Accessibilité

- Contraste du texte d’au moins 4,5:1.
- Zone tactile d’au moins 48 × 48.
- Le texte agrandi par le téléphone ne doit pas être coupé.
- Chaque bouton sans texte a un libellé pour les lecteurs d’écran.