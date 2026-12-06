import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/barre_navigation.dart';
import 'accueil.dart';
import 'decouvrir.dart';
import 'message.dart';
import 'profil.dart';
import 'sante.dart';

/// Écran conteneur gérant la navigation entre les 5 onglets principaux.
class NavigationPrincipale extends StatefulWidget {
  final int indexInitial;

  const NavigationPrincipale({
    super.key,
    this.indexInitial = 0,
  });

  @override
  State<NavigationPrincipale> createState() => _EtatNavigationPrincipale();
}

class _EtatNavigationPrincipale extends State<NavigationPrincipale> {
  late int _indexOngletActif;

  static const List<ElementNavigation> _listeOnglets = [
    ElementNavigation(libelle: 'Accueil', icone: Icons.home_outlined),
    ElementNavigation(libelle: 'Santé', icone: Icons.favorite_border),
    ElementNavigation(libelle: 'Découvrir', icone: Icons.explore_outlined),
    ElementNavigation(libelle: 'Messages', icone: CupertinoIcons.chat_bubble),
    ElementNavigation(libelle: 'Profil', icone: Icons.person_outline),
  ];

  static const List<Widget> _pagesOnglets = [
    PageAccueil(),
    PageSante(),
    PageDecouvrir(),
    PageMessage(),
    PageProfil(),
  ];

  @override
  void initState() {
    super.initState();
    _indexOngletActif = widget.indexInitial;
  }

  void _changerOnglet(int nouvelIndex) {
    if (nouvelIndex == _indexOngletActif) return;
    setState(() {
      _indexOngletActif = nouvelIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF7F5),
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _indexOngletActif,
          sizing: StackFit.expand,
          children: _pagesOnglets,
        ),
      ),
      bottomNavigationBar: BarreNavigation(
        indexSelectionne: _indexOngletActif,
        onglets: _listeOnglets,
        surSelection: _changerOnglet,
      ),
    );
  }
}

