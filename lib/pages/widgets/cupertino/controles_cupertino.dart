import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de CupertinoButton, CupertinoTextField, CupertinoSlider et CupertinoActivityIndicator
class ControlesCupertino extends StatefulWidget {
  const ControlesCupertino({super.key});

  @override
  State<ControlesCupertino> createState() => _ControlesCupertinoState();
}

class _ControlesCupertinoState extends State<ControlesCupertino> {
  double _sliderValue = 40;
  String _saisie = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'CupertinoButton',
          description:
              'Bouton style iOS (exemple du cours p. 90 avec bord arrondi orange).',
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              CupertinoButton(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(30.0),
                onPressed: () {},
                child: Text(
                  'Get Started',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black),
                ),
              ),
              CupertinoButton(
                onPressed: () {},
                child: Text('Bouton texte iOS'),
              ),
              CupertinoButton.filled(
                onPressed: () {},
                child: Text('Filled iOS'),
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'CupertinoTextField, Slider & ActivityIndicator',
          description:
              'Champ de saisie, curseur et indicateur de chargement style iOS.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CupertinoTextField(
                placeholder: 'Taper un texte (style iOS)',
                prefix: Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(CupertinoIcons.person, color: Colors.grey),
                ),
                onChanged: (val) => setState(() => _saisie = val),
              ),
              if (_saisie.isNotEmpty) ...[
                SizedBox(height: 6),
                Text('Saisie : $_saisie'),
              ],
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CupertinoSlider(
                      value: _sliderValue,
                      min: 0,
                      max: 100,
                      onChanged: (val) => setState(() => _sliderValue = val),
                    ),
                  ),
                  SizedBox(width: 12),
                  Text('${_sliderValue.round()}%'),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  CupertinoActivityIndicator(radius: 14),
                  SizedBox(width: 12),
                  Text('CupertinoActivityIndicator'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
