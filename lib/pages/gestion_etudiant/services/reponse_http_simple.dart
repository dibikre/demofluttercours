// Modèle léger représentant la réponse HTTP brute indépendamment de la plateforme
class ReponseHttpSimple {
  final int codeStatut;
  final String corps;

  const ReponseHttpSimple({
    required this.codeStatut,
    required this.corps,
  });
}
