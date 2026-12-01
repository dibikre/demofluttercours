import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples des constructeurs d'Image (cours p. 95-96)
class ExemplesImage extends StatelessWidget {
  const ExemplesImage({super.key});

  // PNG 1x1 pixel vert valide en mémoire pour démontrer Image.memory
  static final Uint8List _pngMemoire = Uint8List.fromList([
    0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
    0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
    0x08, 0x02, 0x00, 0x00, 0x00, 0x90, 0x77, 0x53, 0xDE, 0x00, 0x00, 0x00,
    0x0C, 0x49, 0x44, 0x41, 0x54, 0x08, 0xD7, 0x63, 0x28, 0xD0, 0x60, 0x00,
    0x00, 0x01, 0x22, 0x00, 0xC1, 0xA8, 0xB8, 0x89, 0xA1, 0x00, 0x00, 0x00,
    0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
  ]);

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'Image (constructeurs)',
      description:
          'Image.asset (ressources locales), Image (ImageProvider), Image.network, '
          'Image.memory et Image.file (fichier système).',
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          ExempleLegende(
            legende: 'Image.asset',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/photo.jpg',
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),
          ExempleLegende(
            legende: 'ImageProvider\n(AssetImage)',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image(
                image: AssetImage('assets/images/photo.jpg'),
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                color: Colors.green.withValues(alpha: 0.25),
                colorBlendMode: BlendMode.srcATop,
              ),
            ),
          ),
          ExempleLegende(
            legende: 'Image.memory',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                _pngMemoire,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),
          ExempleLegende(
            legende: 'Image.network',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 90,
                  height: 90,
                  color: Colors.grey[200],
                  child: Icon(Icons.wifi_off, color: Colors.grey),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
