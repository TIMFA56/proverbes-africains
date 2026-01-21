/// Modèle de données pour représenter un proverbe
class Proverbe {
  final String texte;
  final String auteur;
  final String origine;

  const Proverbe({
    required this.texte,
    required this.auteur,
    required this.origine,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Proverbe &&
          runtimeType == other.runtimeType &&
          texte == other.texte &&
          auteur == other.auteur &&
          origine == other.origine;

  @override
  int get hashCode => texte.hashCode ^ auteur.hashCode ^ origine.hashCode;
}


