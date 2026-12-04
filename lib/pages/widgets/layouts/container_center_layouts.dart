import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de Container (BoxDecoration : fond, bordure, ombre) et Center
class ContainerCenterLayouts extends StatelessWidget {
  const ContainerCenterLayouts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'Container',
          child: Center(
            child: Container(
              width: 220,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber[100],
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(2, 4),
                  ),
                ],
              ),
              child: Text(
                'Container avec BoxDecoration',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        SectionCard(
          titre: 'Center',
          child: Container(
            height: 90,
            width: double.infinity,
            color: Colors.grey[200],
            child: Center(
              child: Chip(
                avatar: Icon(Icons.center_focus_strong, color: Colors.green),
                label: Text('Widget centré'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
