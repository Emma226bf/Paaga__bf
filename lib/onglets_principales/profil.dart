import 'package:flutter/material.dart';

/// Page principale de l'onglet Profil ("Mon profil").
class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  static const Color _couleurFond = Color(0xFFFCF7F5);
  static const Color _couleurCarteProfil = Color(0xFFFAA995);
  static const Color _couleurFondAvatar = Color(0xFFEBD9D7);
  static const Color _couleurBoutonModifier = Color(0xFFF5E6E4);
  static const Color _couleurBoutonReglages = Color(0xFF33262B);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF7D7473);
  static const Color _couleurSeparateur = Color(0xFFE5DBD8);

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _couleurFond,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          _construireBarreSuperieure(),
          const SizedBox(height: 16),
          _construireCarteProfil(),
          const SizedBox(height: 28),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Bio :',
              style: TextStyle(
                fontSize: 13.5,
                color: _couleurTexteSecondaire,
              ),
            ),
          ),
          const SizedBox(height: 52),
          _construireStatistiques(),
          const SizedBox(height: 16),
          const Divider(
            color: _couleurSeparateur,
            thickness: 1,
            height: 1,
          ),
          const SizedBox(height: 12),
          const Text(
            'Mon espace',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _couleurTextePrincipal,
            ),
          ),
          const SizedBox(height: 12),
          _construireCarteEspace(),
        ],
      ),
    );
  }

  Widget _construireBarreSuperieure() {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: _couleurTextePrincipal,
          ),
          tooltip: 'Retour',
        ),
        const Expanded(
          child: Center(
            child: Text(
              'Mon profil',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: _couleurTextePrincipal,
                letterSpacing: -0.3,
              ),
            ),
          ),
        ),
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: _couleurBoutonReglages,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.tune,
              size: 20,
              color: Colors.white,
            ),
            tooltip: 'Paramètres',
          ),
        ),
      ],
    );
  }

  Widget _construireCarteProfil() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 22, 16, 26),
          decoration: BoxDecoration(
            color: _couleurCarteProfil,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 36,
                  backgroundColor: _couleurFondAvatar,
                  child: Text(
                    'B',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: _couleurBoutonReglages,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 18),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dah Aurelie',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: _couleurTextePrincipal,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      '@dah_aur2004',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B534E),
                      ),
                    ),
                  ],
                ),
              ),
              const Align(
                alignment: Alignment.topRight,
                child: Icon(
                  Icons.more_vert,
                  size: 20,
                  color: _couleurTextePrincipal,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 12,
          bottom: -16,
          child: Material(
            color: _couleurBoutonModifier,
            borderRadius: BorderRadius.circular(22),
            elevation: 2,
            shadowColor: const Color(0x1A000000),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(22),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Modifier',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: _couleurTextePrincipal,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(
                      Icons.edit_outlined,
                      size: 14,
                      color: _couleurTextePrincipal,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _construireStatistiques() {
    return const Row(
      children: [
        Expanded(
          child: _StatistiqueProfil(
            icone: Icons.bookmark_border,
            valeur: '12',
            libelle: 'Favoris',
          ),
        ),
        Expanded(
          child: _StatistiqueProfil(
            icone: Icons.person_add,
            valeur: '15',
            libelle: 'Abonnements',
          ),
        ),
        Expanded(
          child: _StatistiqueProfil(
            icone: Icons.person,
            valeur: '1200',
            libelle: 'Abonnés',
          ),
        ),
      ],
    );
  }

  Widget _construireCarteEspace() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _ElementEspaceProfil(
            icone: Icons.verified_user_outlined,
            titre: 'Confidentialité',
            sousTitre: 'Vos données, vos choix',
            surClic: () {},
          ),
          _ElementEspaceProfil(
            icone: Icons.bookmark_border,
            titre: 'Mes ressources',
            sousTitre: 'Retrouver vos contenus sauvegardés',
            surClic: () {},
          ),
          _ElementEspaceProfil(
            icone: Icons.light_mode_outlined,
            titre: 'Apparence',
            sousTitre: 'Mode clair',
            surClic: () {},
          ),
        ],
      ),
    );
  }
}

class _StatistiqueProfil extends StatelessWidget {
  final IconData icone;
  final String valeur;
  final String libelle;

  const _StatistiqueProfil({
    required this.icone,
    required this.valeur,
    required this.libelle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icone,
              size: 19,
              color: PageProfil._couleurTextePrincipal,
            ),
            const SizedBox(width: 4),
            Text(
              valeur,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: PageProfil._couleurTextePrincipal,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          libelle,
          style: const TextStyle(
            fontSize: 12,
            color: PageProfil._couleurTexteSecondaire,
          ),
        ),
      ],
    );
  }
}

class _ElementEspaceProfil extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String sousTitre;
  final VoidCallback surClic;

  const _ElementEspaceProfil({
    required this.icone,
    required this.titre,
    required this.sousTitre,
    required this.surClic,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: surClic,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        child: Row(
          children: [
            Icon(
              icone,
              size: 22,
              color: PageProfil._couleurTextePrincipal,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titre,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: PageProfil._couleurTextePrincipal,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sousTitre,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: PageProfil._couleurTexteSecondaire,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward,
              size: 19,
              color: PageProfil._couleurTextePrincipal,
            ),
          ],
        ),
      ),
    );
  }
}
