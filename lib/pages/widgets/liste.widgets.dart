import 'package:flutter/material.dart';
import 'media/lesMedia.dart';
import 'espacement/lesEspacements.dart';
import 'listview/lesListViews.dart';
import 'grilles/lesGrilles.dart';
import 'flow/lesFlow.dart';
import 'navigation/lesNavigation.dart';
import 'menus/lesMenus.dart';
import 'pickers/lesPickers.dart';
import 'dialogs/lesDialogs.dart';
import 'cupertino/lesCupertino.dart';
import 'layouts/lesLayouts.dart';
import 'etat/lesEtats.dart';
import 'texte/lesText.dart';
import 'boutons/lesCommonboutons.dart';
import 'floating/lesFloatingActionButtons.dart';
import 'floating/extended/lesFabExtended.dart';
import 'iconbutton/lesIconButton.dart';
import 'segmentedbutton/lesSegmentedButton.dart';
import 'chip/lesChips.dart';
import 'controles/lesControles.dart';
import 'textfield/lesTextField.dart';
import 'indicateurs/lesIndicateurs.dart';
import 'card/lesCards.dart';
import 'image/utilisation_image.dart';

// Un widget présenté dans la section "Les Widgets"
class WidgetItem {
  final String titre;
  final String description;
  final IconData icone;
  final Widget page;

  const WidgetItem({
    required this.titre,
    required this.description,
    required this.icone,
    required this.page,
  });
}

// Liste des widgets : pour en ajouter un, il suffit d'ajouter une entrée ici
const List<WidgetItem> listeWidgets = [
  WidgetItem(
    titre: 'Image & Icon',
    description: 'Constructeurs Image (asset, network, memory) et Icon / IconData',
    icone: Icons.perm_media,
    page: LesMedia(),
  ),
  WidgetItem(
    titre: 'Padding, Align & Expanded',
    description: 'Marges EdgeInsets, alignement FractionalOffset et espace flexible',
    icone: Icons.format_align_center,
    page: LesEspacements(),
  ),
  WidgetItem(
    titre: 'ListView',
    description: 'Listes simples, icônes, ListTile et Card + ListTile',
    icone: Icons.view_list,
    page: LesListViews(),
  ),
  WidgetItem(
    titre: 'GridView & Table',
    description: 'Grille GridView.count et tableau structuré Table / TableRow',
    icone: Icons.grid_view,
    page: LesGrilles(),
  ),
  WidgetItem(
    titre: 'Flow (Menu animé)',
    description: 'Positionnement personnalisé avec FlowDelegate et AnimationController',
    icone: Icons.blur_circular,
    page: LesFlow(),
  ),
  WidgetItem(
    titre: 'Navigation & Onglets',
    description: 'Scaffold, AppBar, BottomNavigationBar, TabBar et TabBarView',
    icone: Icons.tab,
    page: LesNavigation(),
  ),
  WidgetItem(
    titre: 'Menus & Barres',
    description: 'DropdownButton, PopupMenuButton et OverflowBar (ex-ButtonBar)',
    icone: Icons.arrow_drop_down_circle,
    page: LesMenus(),
  ),
  WidgetItem(
    titre: 'Radio & Pickers',
    description: 'Boutons Radio, DatePicker et TimePicker',
    icone: Icons.radio_button_checked,
    page: LesPickers(),
  ),
  WidgetItem(
    titre: 'Dialogs',
    description: 'AlertDialog et SimpleDialog (boîtes de dialogue modales)',
    icone: Icons.chat_bubble_outline,
    page: LesDialogs(),
  ),
  WidgetItem(
    titre: 'Cupertino (iOS)',
    description: 'Boutons, pickers, dialogues, barres et navigation style iOS',
    icone: Icons.phone_iphone,
    page: LesCupertino(),
  ),
  WidgetItem(
    titre: 'Layouts',
    description: 'Container, Center, Row, Column et Stack',
    icone: Icons.view_quilt,
    page: LesLayouts(),
  ),
  WidgetItem(
    titre: 'Stateless & Stateful',
    description: 'Widgets de maintenance d\'état (StatelessWidget et StatefulWidget)',
    icone: Icons.sync,
    page: LesEtats(),
  ),
  WidgetItem(
    titre: 'Text',
    description: 'TextStyle, alignement, direction (LTR/RTL) et Text.rich',
    icone: Icons.title,
    page: LesText(),
  ),
  WidgetItem(
    titre: 'Common boutons',
    description: 'Les 5 types de boutons Material 3 et leurs effets',
    icone: Icons.smart_button,
    page: LesCommonBoutons(),
  ),
  WidgetItem(
    titre: 'Les Floating Action Buttons',
    description: 'Les 4 variantes du FAB, ses couleurs et ses effets',
    icone: Icons.add_circle,
    page: LesFloatingActionButtons(),
  ),
  WidgetItem(
    titre: 'FloatingActionButton.extended',
    description: 'Le constructeur extended : label, icône, style et réduction',
    icone: Icons.edit_note,
    page: LesFabExtended(),
  ),
  WidgetItem(
    titre: 'IconButton',
    description: 'Les 4 types, le bouton à bascule et la personnalisation',
    icone: Icons.touch_app,
    page: LesIconButton(),
  ),
  WidgetItem(
    titre: 'SegmentedButton',
    description: 'Sélection unique, multiple et personnalisation des segments',
    icone: Icons.view_week,
    page: LesSegmentedButton(),
  ),
  WidgetItem(
    titre: 'Chip',
    description: 'ActionChip, FilterChip, ChoiceChip, InputChip et styles',
    icone: Icons.label,
    page: LesChips(),
  ),
  WidgetItem(
    titre: 'Switch & Checkbox',
    description: 'Interrupteurs, cases à cocher classiques et tristate',
    icone: Icons.toggle_on,
    page: LesControles(),
  ),
  WidgetItem(
    titre: 'TextField',
    description: 'Champs de saisie, bordures, mot de passe et validation',
    icone: Icons.text_fields,
    page: LesTextField(),
  ),
  WidgetItem(
    titre: 'Slider & Progression',
    description: 'Curseurs continu/discret, RangeSlider et barres de progression',
    icone: Icons.tune,
    page: LesIndicateurs(),
  ),
  WidgetItem(
    titre: 'Card & ListTile',
    description: 'Les 3 variantes de Card, carte cliquable et ListTile',
    icone: Icons.credit_card,
    page: LesCards(),
  ),
  WidgetItem(
    titre: 'utilisation Image',
    description: 'Page vierge à coder soi-même',
    icone: Icons.image,
    page: UtilisationImage(),
  ),
];