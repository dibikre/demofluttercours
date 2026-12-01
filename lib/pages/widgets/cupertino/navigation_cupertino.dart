import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../section_card.dart';

// Aperçu de CupertinoNavigationBar, CupertinoPageScaffold, CupertinoTabScaffold/TabBar/TabView
// et des transitions CupertinoPageRoute / CupertinoFullscreenDialogTransition
class NavigationCupertino extends StatelessWidget {
  const NavigationCupertino({super.key});

  void _ouvrirPageCupertino(BuildContext context, {bool pleinEcran = false}) {
    Navigator.push(
      context,
      CupertinoPageRoute<void>(
        fullscreenDialog: pleinEcran,
        builder: (context) => CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text(
              pleinEcran ? 'Fullscreen Dialog iOS' : 'CupertinoPageScaffold',
            ),
          ),
          child: SafeArea(
            child: Center(
              child: CupertinoButton.filled(
                onPressed: () => Navigator.pop(context),
                child: Text('Fermer'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'Navigation & Scaffolds Cupertino',
      description:
          'CupertinoTabScaffold, CupertinoTabBar, CupertinoTabView, CupertinoNavigationBar '
          'et transitions de page iOS.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CupertinoTabScaffold(
                tabBar: CupertinoTabBar(
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.home),
                      label: 'Accueil',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(CupertinoIcons.settings),
                      label: 'Réglages',
                    ),
                  ],
                ),
                tabBuilder: (context, index) => CupertinoTabView(
                  builder: (context) => CupertinoPageScaffold(
                    navigationBar: CupertinoNavigationBar(
                      automaticallyImplyLeading: false,
                      middle: Text(index == 0 ? 'Accueil iOS' : 'Réglages iOS'),
                    ),
                    child: Center(
                      child: Text(
                        index == 0 ? 'CupertinoTabView 1' : 'CupertinoTabView 2',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              OutlinedButton(
                onPressed: () => _ouvrirPageCupertino(context),
                child: Text('CupertinoPageTransition'),
              ),
              OutlinedButton(
                onPressed: () =>
                    _ouvrirPageCupertino(context, pleinEcran: true),
                child: Text('FullscreenDialogTransition'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
