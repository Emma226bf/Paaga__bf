import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Modèle représentant une publication affichée dans l'onglet Accueil.
class PublicationAccueil {
  final String auteur;
  final String? initialeAuteur;
  final bool estAnonyme;
  final String tempsEcoule;
  final String contenu;
  final bool aUneImage;
  final String? legendeImage;
  final int nombreSoutiens;
  final int nombreReponses;
  final bool estSoutenu;
  final bool afficherMenuOptions;
  final bool afficherPartage;

  const PublicationAccueil({
    required this.auteur,
    this.initialeAuteur,
    this.estAnonyme = false,
    required this.tempsEcoule,
    required this.contenu,
    this.aUneImage = false,
    this.legendeImage,
    required this.nombreSoutiens,
    required this.nombreReponses,
    this.estSoutenu = false,
    this.afficherMenuOptions = false,
    this.afficherPartage = false,
  });

  PublicationAccueil copierAvec({
    int? nombreSoutiens,
    bool? estSoutenu,
  }) {
    return PublicationAccueil(
      auteur: auteur,
      initialeAuteur: initialeAuteur,
      estAnonyme: estAnonyme,
      tempsEcoule: tempsEcoule,
      contenu: contenu,
      aUneImage: aUneImage,
      legendeImage: legendeImage,
      nombreSoutiens: nombreSoutiens ?? this.nombreSoutiens,
      nombreReponses: nombreReponses,
      estSoutenu: estSoutenu ?? this.estSoutenu,
      afficherMenuOptions: afficherMenuOptions,
      afficherPartage: afficherPartage,
    );
  }
}

/// Page principale de l'onglet Accueil ("Quoi de neuf ?").
class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _EtatPageAccueil();
}

class _EtatPageAccueil extends State<PageAccueil> {
  static const Color _couleurFond = Color(0xFFFCF7F5);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF7D7473);

  late List<PublicationAccueil> _publications;

  @override
  void initState() {
    super.initState();
    _publications = [
      const PublicationAccueil(
        auteur: 'Anonyme#56320',
        estAnonyme: true,
        tempsEcoule: 'il y a 2 h',
        contenu:
            "Aujourd'hui, j'ai osé demander de l'aide. Et ça m'a fait un bien fou.",
        nombreSoutiens: 24,
        nombreReponses: 8,
      ),
      const PublicationAccueil(
        auteur: 'Bertille',
        initialeAuteur: 'B',
        tempsEcoule: 'il y a 1 min',
        contenu:
            "Salut, je recherche une solution contre ce problème que j'ai découvert depuis 2 jours.",
        aUneImage: true,
        legendeImage: 'Photo du post',
        nombreSoutiens: 100,
        nombreReponses: 10,
        estSoutenu: true,
        afficherMenuOptions: true,
        afficherPartage: true,
      ),
    ];
  }

  void _basculerSoutien(int index) {
    setState(() {
      final PublicationAccueil publication = _publications[index];
      final bool nouvelEtatSoutien = !publication.estSoutenu;
      final int nouveauTotal = nouvelEtatSoutien
          ? publication.nombreSoutiens + 1
          : publication.nombreSoutiens - 1;

      _publications[index] = publication.copierAvec(
        estSoutenu: nouvelEtatSoutien,
        nombreSoutiens: nouveauTotal,
      );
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
          for (int index = 0; index < _publications.length; index++) ...[
            _CartePublication(
              publication: _publications[index],
              surClicSoutien: () => _basculerSoutien(index),
            ),
            if (index < _publications.length - 1) const SizedBox(height: 16),
          ],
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
                'Quoi de neuf ?',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: _couleurTextePrincipal,
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Un espace pour vous.',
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
}

class _CartePublication extends StatelessWidget {
  final PublicationAccueil publication;
  final VoidCallback surClicSoutien;

  static const Color _couleurAccent = Color(0xFF9C544B);
  static const Color _couleurFondAvatar = Color(0xFFF3DFDC);
  static const Color _couleurFondPhoto = Color(0xFFE8D1C8);
  static const Color _couleurTextePhoto = Color(0xFF7C5B53);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF7D7473);
  static const Color _couleurAuteur = Color(0xFF6B6261);

  const _CartePublication({
    required this.publication,
    required this.surClicSoutien,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _construireEnTeteAuteur(),
          const SizedBox(height: 12),
          Text(
            publication.contenu,
            style: const TextStyle(
              fontSize: 14.5,
              height: 1.4,
              color: _couleurTextePrincipal,
            ),
          ),
          if (publication.aUneImage) ...[
            const SizedBox(height: 14),
            _construireBlocPhoto(),
          ],
          const SizedBox(height: 16),
          _construireBarreActions(),
        ],
      ),
    );
  }

  Widget _construireEnTeteAuteur() {
    return Row(
      children: [
        if (publication.estAnonyme)
          const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(
              Icons.person_outline,
              size: 22,
              color: _couleurTextePrincipal,
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: _couleurFondAvatar,
              child: Text(
                publication.initialeAuteur ??
                    publication.auteur.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: _couleurAccent,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: publication.auteur,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                    color: _couleurAuteur,
                  ),
                ),
                TextSpan(
                  text: ' · ${publication.tempsEcoule}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: _couleurTexteSecondaire,
                  ),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (publication.afficherMenuOptions)
          const Icon(
            Icons.more_vert,
            size: 20,
            color: _couleurTexteSecondaire,
          ),
      ],
    );
  }

  Widget _construireBlocPhoto() {
    return Stack(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: _couleurFondPhoto,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.image_outlined,
                size: 34,
                color: _couleurTextePhoto,
              ),
              const SizedBox(height: 6),
              Text(
                publication.legendeImage ?? 'Photo du post',
                style: const TextStyle(
                  fontSize: 13,
                  color: _couleurTextePhoto,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 12,
          bottom: 12,
          child: Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.crop_free,
              size: 19,
              color: _couleurTextePrincipal,
            ),
          ),
        ),
      ],
    );
  }

  Widget _construireBarreActions() {
    return Row(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: surClicSoutien,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                publication.estSoutenu
                    ? Icons.favorite
                    : Icons.favorite_border,
                size: 20,
                color: _couleurAccent,
              ),
              const SizedBox(width: 6),
              Text(
                '${publication.nombreSoutiens} soutiens',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      publication.estSoutenu ? FontWeight.w600 : FontWeight.w500,
                  color: _couleurAccent,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 26),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              CupertinoIcons.chat_bubble,
              size: 18,
              color: _couleurAuteur,
            ),
            const SizedBox(width: 6),
            Text(
              '${publication.nombreReponses} réponses',
              style: const TextStyle(
                fontSize: 13,
                color: _couleurAuteur,
              ),
            ),
          ],
        ),
        const Spacer(),
        if (publication.afficherPartage)
          const Icon(
            CupertinoIcons.arrowshape_turn_up_right,
            size: 19,
            color: _couleurAuteur,
          ),
      ],
    );
  }
}
