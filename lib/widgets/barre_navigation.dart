import 'package:flutter/material.dart';

/// Modèle représentant un onglet de la barre de navigation.
class ElementNavigation {
  final String libelle;
  final IconData icone;

  const ElementNavigation({
    required this.libelle,
    required this.icone,
  });
}

/// Barre de navigation inférieure personnalisée avec pastille arrondie
/// englobant l'icône et le libellé de l'onglet actif.
class BarreNavigation extends StatelessWidget {
  final int indexSelectionne;
  final List<ElementNavigation> onglets;
  final ValueChanged<int> surSelection;

  static const Color _couleurFondBarre = Color(0xFFFCF7F5);
  static const Color _couleurFondSelection = Color(0xFFF3DFDC);
  static const Color _couleurActive = Color(0xFF9C544B);
  static const Color _couleurInactive = Color(0xFF7D7473);

  const BarreNavigation({
    super.key,
    required this.indexSelectionne,
    required this.onglets,
    required this.surSelection,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _couleurFondBarre,
        border: Border(
          top: BorderSide(color: Color(0xFFF0E8E6), width: 0.8),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(onglets.length, (int index) {
              final ElementNavigation onglet = onglets[index];
              final bool estSelectionne = index == indexSelectionne;
              final Color couleurElement =
                  estSelectionne ? _couleurActive : _couleurInactive;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => surSelection(index),
                  child: Center(
                    heightFactor: 1.0,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: estSelectionne
                            ? _couleurFondSelection
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            onglet.icone,
                            size: 24,
                            color: couleurElement,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            onglet.libelle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: estSelectionne
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: couleurElement,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

