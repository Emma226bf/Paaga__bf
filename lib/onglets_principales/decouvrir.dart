import 'package:flutter/material.dart';

/// Catégories de filtrage disponibles dans l'onglet Découvrir.
enum CategorieDecouvrir {
  pourVous,
  bienEtre,
  sante,
}

/// Page principale de l'onglet Découvrir.
class PageDecouvrir extends StatefulWidget {
  const PageDecouvrir({super.key});

  @override
  State<PageDecouvrir> createState() => _EtatPageDecouvrir();
}

class _EtatPageDecouvrir extends State<PageDecouvrir> {
  static const Color _couleurFond = Color(0xFFFCF7F5);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF7D7473);
  static const Color _couleurFiltreActif = Color(0xFF3A2E32);

  final TextEditingController _controleurRecherche = TextEditingController();
  CategorieDecouvrir _categorieSelectionnee = CategorieDecouvrir.pourVous;

  @override
  void dispose() {
    _controleurRecherche.dispose();
    super.dispose();
  }

  void _selectionnerCategorie(CategorieDecouvrir nouvelleCategorie) {
    if (nouvelleCategorie == _categorieSelectionnee) return;
    setState(() {
      _categorieSelectionnee = nouvelleCategorie;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _couleurFond,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
        children: [
          _construireEnTete(),
          const SizedBox(height: 18),
          _construireBarreRecherche(),
          const SizedBox(height: 16),
          _construireFiltres(),
        ],
      ),
    );
  }

  Widget _construireEnTete() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Découvrir',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: _couleurTextePrincipal,
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Ouvrez de nouveaux horizons.',
                style: TextStyle(
                  fontSize: 14,
                  color: _couleurTexteSecondaire,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 12,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_outlined,
              color: _couleurTextePrincipal,
              size: 22,
            ),
            tooltip: 'Notifications',
          ),
        ),
      ],
    );
  }

  Widget _construireBarreRecherche() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 14,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: _controleurRecherche,
        style: const TextStyle(
          fontSize: 14,
          color: _couleurTextePrincipal,
        ),
        decoration: const InputDecoration(
          hintText: 'Un sujet, une envie, un besoin...',
          hintStyle: TextStyle(
            fontSize: 14,
            color: _couleurTexteSecondaire,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 16, right: 10),
            child: Icon(
              Icons.search,
              color: Color(0xFF5A5251),
              size: 22,
            ),
          ),
          prefixIconConstraints: BoxConstraints(minWidth: 44, minHeight: 48),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _construireFiltres() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _construirePuceFiltre(
            libelle: 'Pour vous',
            categorie: CategorieDecouvrir.pourVous,
          ),
          const SizedBox(width: 10),
          _construirePuceFiltre(
            libelle: 'Bien-être',
            categorie: CategorieDecouvrir.bienEtre,
          ),
          const SizedBox(width: 10),
          _construirePuceFiltre(
            libelle: 'Santé',
            categorie: CategorieDecouvrir.sante,
          ),
        ],
      ),
    );
  }

  Widget _construirePuceFiltre({
    required String libelle,
    required CategorieDecouvrir categorie,
  }) {
    final bool estSelectionnee = _categorieSelectionnee == categorie;

    return GestureDetector(
      onTap: () => _selectionnerCategorie(categorie),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: estSelectionnee ? _couleurFiltreActif : Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          libelle,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: estSelectionnee ? Colors.white : const Color(0xFF6B6261),
          ),
        ),
      ),
    );
  }
}
