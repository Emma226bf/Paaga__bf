import 'package:flutter/material.dart';

/// Modèle représentant un jour dans la bande de calendrier hebdomadaire.
class JourCalendrier {
  final String nomJour;
  final String numeroJour;
  final bool aUnIndicateur;

  const JourCalendrier({
    required this.nomJour,
    required this.numeroJour,
    this.aUnIndicateur = false,
  });
}

/// Page principale de l'onglet Santé.
class PageSante extends StatefulWidget {
  const PageSante({super.key});

  @override
  State<PageSante> createState() => _EtatPageSante();
}

class _EtatPageSante extends State<PageSante> {
  static const Color _couleurFond = Color(0xFFFCF7F5);
  static const Color _couleurLavande = Color(0xFFD5C4EB);
  static const Color _couleurCorail = Color(0xFFF09882);
  static const Color _couleurRosePoudre = Color(0xFFF3E2E0);
  static const Color _couleurSombre = Color(0xFF33262B);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF7D7473);
  static const Color _couleurAccent = Color(0xFF9C544B);

  static const List<JourCalendrier> _joursSemaine = [
    JourCalendrier(nomJour: 'Dim', numeroJour: '22'),
    JourCalendrier(nomJour: 'Lun', numeroJour: '23', aUnIndicateur: true),
    JourCalendrier(nomJour: 'Mar', numeroJour: '24'),
    JourCalendrier(nomJour: 'Mer', numeroJour: '25', aUnIndicateur: true),
    JourCalendrier(nomJour: 'Jeu', numeroJour: '26'),
    JourCalendrier(nomJour: 'Ven', numeroJour: '27', aUnIndicateur: true),
    JourCalendrier(nomJour: 'Sam', numeroJour: '28', aUnIndicateur: true),
  ];

  static const List<String> _optionsHumeur = [
    'Pas trop',
    'Ça va',
    'Très bien',
  ];

  int _indexJourSelectionne = 3;
  int _indexHumeurSelectionnee = 1;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _couleurFond,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          _construireEnTete(),
          const SizedBox(height: 16),
          _construireCarteIdentiteSante(),
          const SizedBox(height: 16),
          _construireBandeCalendrier(),
          const SizedBox(height: 18),
          const Text(
            'Suivis',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _couleurTextePrincipal,
            ),
          ),
          const SizedBox(height: 12),
          _construireGrilleSuivis(),
          const SizedBox(height: 16),
          _construireCarteHumeur(),
        ],
      ),
    );
  }

  Widget _construireEnTete() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: Color(0xFFF3DFDC),
          child: Text(
            'A',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _couleurAccent,
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bonjour Aurelie,',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: _couleurTextePrincipal,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 2),
              Text(
                "Aujourd'hui, 25 Nov",
                style: TextStyle(
                  fontSize: 13,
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

  Widget _construireCarteIdentiteSante() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _couleurLavande,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  'DAH Aurelie',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _couleurTextePrincipal,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
              Text(
                '5 Avril 2008',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF4F464D),
                ),
              ),
            ],
          ),
          SizedBox(height: 50),
          Text(
            'DAH Malik',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF4F464D),
            ),
          ),
          SizedBox(height: 2),
          Text(
            '(+226) 56907045',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF4F464D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construireBandeCalendrier() {
    return Row(
      children: List.generate(_joursSemaine.length, (int index) {
        final JourCalendrier jour = _joursSemaine[index];
        final bool estSelectionne = index == _indexJourSelectionne;

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.5),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _indexJourSelectionne = index;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: estSelectionne ? _couleurSombre : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: estSelectionne
                        ? _couleurSombre
                        : const Color(0xFFEBE2DF),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 6,
                      child: jour.aUnIndicateur
                          ? Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(
                                color: estSelectionne
                                    ? Colors.white
                                    : _couleurTextePrincipal,
                                shape: BoxShape.circle,
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      jour.nomJour,
                      style: TextStyle(
                        fontSize: 11,
                        color: estSelectionne
                            ? Colors.white70
                            : _couleurTexteSecondaire,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      jour.numeroJour,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: estSelectionne
                            ? Colors.white
                            : _couleurTextePrincipal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _construireGrilleSuivis() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 11,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _couleurCorail,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5E6E4),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'Ven 25',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _couleurTextePrincipal,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Règles bientôt',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _couleurTextePrincipal,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Prochaines\nrègles\nprévues dans\n3 jours.',
                    style: TextStyle(
                      fontSize: 16.5,
                      height: 1.3,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1A1617),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 19,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 10,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _couleurRosePoudre,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text(
                            'Défis du Jour',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: _couleurTextePrincipal,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Parcourir\n1km',
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.2,
                            fontWeight: FontWeight.w500,
                            color: _couleurTextePrincipal,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: _couleurTextePrincipal,
                                  width: 3.5,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '7.33 km',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: _couleurTextePrincipal,
                                    ),
                                  ),
                                  Text(
                                    '6:55 /km',
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      color: _couleurTexteSecondaire,
                                    ),
                                  ),
                                  Text(
                                    '50m 43s',
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      color: _couleurTexteSecondaire,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: _couleurRosePoudre,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _PastilleServiceSante(
                        icone: Icons.medical_services_outlined,
                      ),
                      _PastilleServiceSante(
                        icone: Icons.local_hospital_outlined,
                      ),
                      _PastilleServiceSante(
                        icone: Icons.person_outline,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construireCarteHumeur() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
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
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Comment allez-vous ?',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _couleurTextePrincipal,
                  ),
                ),
              ),
              Text(
                "Aujourd'hui",
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _couleurAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: List.generate(_optionsHumeur.length, (int index) {
              final bool estSelectionnee = index == _indexHumeurSelectionnee;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() {
                      _indexHumeurSelectionnee = index;
                    });
                  },
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: estSelectionnee
                            ? _couleurSombre
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Text(
                        _optionsHumeur[index],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: estSelectionnee
                              ? Colors.white
                              : const Color(0xFF6B6261),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _PastilleServiceSante extends StatelessWidget {
  final IconData icone;

  const _PastilleServiceSante({required this.icone});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: _EtatPageSante._couleurLavande,
          width: 3,
        ),
      ),
      child: Icon(
        icone,
        size: 18,
        color: _EtatPageSante._couleurTextePrincipal,
      ),
    );
  }
}
