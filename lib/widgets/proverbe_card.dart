import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/proverbe.dart';

/// Widget réutilisable pour afficher une carte de proverbe
class ProverbeCard extends StatelessWidget {
  final Proverbe proverbe;

  const ProverbeCard({
    super.key,
    required this.proverbe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.9,
        minWidth: 200,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(
        horizontal: 24.0,
        vertical: 20.0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.whiteWithOpacity(0.92),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackWithOpacity(0.15),
            blurRadius: 8,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icône décorative
          const Icon(
            Icons.format_quote,
            size: 32,
            color: AppColors.primaryBrown,
          ),
          const SizedBox(height: 16),

          // Texte du proverbe - taille adaptative
          Text(
            proverbe.texte,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: _getFontSize(proverbe.texte).toDouble(),
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                  color: Colors.grey.shade800,
                  fontStyle: FontStyle.italic,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // Badge auteur
          _buildAuthorBadge(context),
        ],
      ),
    );
  }

  /// Construit le badge avec l'auteur et l'origine
  Widget _buildAuthorBadge(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.beige.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            proverbe.auteur,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.primaryBrown,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            proverbe.origine,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.sienna,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
          ),
        ],
      ),
    );
  }

  /// Détermine la taille de police selon la longueur du texte
  int _getFontSize(String texte) {
    return texte.length > 100 ? 18 : 20;
  }
}

