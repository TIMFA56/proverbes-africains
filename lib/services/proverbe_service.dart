import 'dart:math';
import '../models/proverbe.dart';

/// Service pour gérer les opérations sur les proverbes
class ProverbeService {
  final Random _random = Random();

  /// Obtient un proverbe aléatoire différent du proverbe actuel
  Proverbe getRandomProverbe(
    List<Proverbe> proverbes, {
    Proverbe? exclude,
  }) {
    if (proverbes.isEmpty) {
      throw ArgumentError('La liste de proverbes ne peut pas être vide');
    }

    if (proverbes.length == 1) {
      return proverbes.first;
    }

    Proverbe nouveauProverbe;
    do {
      nouveauProverbe = proverbes[_random.nextInt(proverbes.length)];
    } while (nouveauProverbe == exclude && proverbes.length > 1);

    return nouveauProverbe;
  }

  /// Détermine la taille de police selon la longueur du texte
  int getFontSize(String texte) {
    return texte.length > 100 ? 18 : 20;
  }
}


