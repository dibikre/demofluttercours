import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples du widget basique Text : style, alignement, direction et troncature
class ExemplesText extends StatelessWidget {
  const ExemplesText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'TextStyle, alignement et direction',
          description:
              'Propriétés style, maxLines, textAlign et textDirection (LTR / RTL).',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'الشكدالي السلامي',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrangeAccent,
                  fontSize: 30,
                ),
                maxLines: 3,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
              SizedBox(height: 12),
              Text(
                'Bonjour mes étudiants',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrangeAccent,
                  fontSize: 30,
                ),
                maxLines: 3,
                textAlign: TextAlign.center,
                textDirection: TextDirection.ltr,
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'Overflow et Text.rich',
          description:
              'Gestion des textes longs (ellipsis) et styles multiples dans un même bloc.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ceci est un très long texte qui dépasse une seule ligne et se termine par des points de suspension.',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16),
              ),
              Divider(height: 24),
              Text.rich(
                TextSpan(
                  text: 'Texte normal, ',
                  style: TextStyle(fontSize: 16),
                  children: [
                    TextSpan(
                      text: 'en gras vert',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    TextSpan(text: ' et '),
                    TextSpan(
                      text: 'en italique souligné',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(text: '.'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
