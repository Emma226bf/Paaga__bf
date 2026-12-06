import 'package:flutter/material.dart';

/// Catégories de filtrage disponibles dans l'onglet Messages.
enum CategorieMessage {
  tous,
  anonymes,
  commentaires,
}

/// Modèle représentant une conversation ou un fil de commentaires.
class ConversationMessage {
  final String titre;
  final String apercu;
  final String heure;
  final CategorieMessage categorie;
  final int nombreNonLus;
  final bool estAnonyme;
  final String? initiale;

  const ConversationMessage({
    required this.titre,
    required this.apercu,
    required this.heure,
    required this.categorie,
    this.nombreNonLus = 0,
    this.estAnonyme = false,
    this.initiale,
  });
}

/// Page principale de l'onglet Messages ("Mes messages").
class PageMessage extends StatefulWidget {
  const PageMessage({super.key});

  @override
  State<PageMessage> createState() => _EtatPageMessage();
}

class _EtatPageMessage extends State<PageMessage> {
  static const Color _couleurFond = Color(0xFFFCF7F5);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF7D7473);
  static const Color _couleurFiltreActif = Color(0xFF3A2E32);

  final TextEditingController _controleurRecherche = TextEditingController();
  String _texteRecherche = '';
  CategorieMessage _categorieSelectionnee = CategorieMessage.tous;

  static const List<ConversationMessage> _conversations = [
    ConversationMessage(
      titre: 'Anonyme #5692',
      apercu: 'Merci pour vos mots, ça aide beaucoup.',
      heure: '10:24',
      categorie: CategorieMessage.anonymes,
      nombreNonLus: 1,
      estAnonyme: true,
    ),
    ConversationMessage(
      titre: 'KAMBOU Lea',
      apercu:
          "Bonjour, j'aimerais vous rencontrer pour vous exposer ma situation. Vous ..",
      heure: 'Hier',
      categorie: CategorieMessage.tous,
      nombreNonLus: 1,
      initiale: 'L',
    ),
    ConversationMessage(
      titre: 'Commentaire #Mariam',
      apercu:
          "J'ai également le même problème. Je reste à l'écoute s'il y'a une astuce.",
      heure: 'Lun.',
      categorie: CategorieMessage.commentaires,
      initiale: 'M',
    ),
  ];

  @override
  void dispose() {
    _controleurRecherche.dispose();
    super.dispose();
  }

  List<ConversationMessage> get _conversationsFiltrees {
    final String requete = _texteRecherche.trim().toLowerCase();

    return _conversations.where((ConversationMessage conversation) {
      final bool correspondCategorie =
          _categorieSelectionnee == CategorieMessage.tous ||
              conversation.categorie == _categorieSelectionnee;

      if (!correspondCategorie) return false;
      if (requete.isEmpty) return true;

      return conversation.titre.toLowerCase().contains(requete) ||
          conversation.apercu.toLowerCase().contains(requete);
    }).toList();
  }

  void _selectionnerCategorie(CategorieMessage nouvelleCategorie) {
    if (nouvelleCategorie == _categorieSelectionnee) return;
    setState(() {
      _categorieSelectionnee = nouvelleCategorie;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<ConversationMessage> listeAffichee = _conversationsFiltrees;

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
          const SizedBox(height: 18),
          if (listeAffichee.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'Aucune conversation trouvée.',
                  style: TextStyle(
                    fontSize: 14,
                    color: _couleurTexteSecondaire,
                  ),
                ),
              ),
            )
          else
            for (int index = 0; index < listeAffichee.length; index++) ...[
              _CarteConversation(conversation: listeAffichee[index]),
              if (index < listeAffichee.length - 1) const SizedBox(height: 12),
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
                'Mes messages',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: _couleurTextePrincipal,
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Des liens qui font du bien.',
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
        onChanged: (String valeur) {
          setState(() {
            _texteRecherche = valeur;
          });
        },
        style: const TextStyle(
          fontSize: 14,
          color: _couleurTextePrincipal,
        ),
        decoration: const InputDecoration(
          hintText: 'Rechercher une conversation',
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
            libelle: 'Tous',
            categorie: CategorieMessage.tous,
          ),
          const SizedBox(width: 10),
          _construirePuceFiltre(
            libelle: 'Anonymes',
            categorie: CategorieMessage.anonymes,
          ),
          const SizedBox(width: 10),
          _construirePuceFiltre(
            libelle: 'Commentaires',
            categorie: CategorieMessage.commentaires,
          ),
        ],
      ),
    );
  }

  Widget _construirePuceFiltre({
    required String libelle,
    required CategorieMessage categorie,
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

class _CarteConversation extends StatelessWidget {
  final ConversationMessage conversation;

  static const Color _couleurFondAvatar = Color(0xFFF3DFDC);
  static const Color _couleurAccent = Color(0xFF9C544B);
  static const Color _couleurBadgeNonLu = Color(0xFFF28B74);
  static const Color _couleurTextePrincipal = Color(0xFF2B2524);
  static const Color _couleurTexteSecondaire = Color(0xFF6B6261);
  static const Color _couleurHeure = Color(0xFF7D7473);

  const _CarteConversation({required this.conversation});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _construireAvatar(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        conversation.titre,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: _couleurTextePrincipal,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      conversation.heure,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _couleurHeure,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        conversation.apercu,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: _couleurTexteSecondaire,
                        ),
                      ),
                    ),
                    if (conversation.nombreNonLus > 0) ...[
                      const SizedBox(width: 10),
                      Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: _couleurBadgeNonLu,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${conversation.nombreNonLus}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _couleurTextePrincipal,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construireAvatar() {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _couleurFondAvatar,
        borderRadius: BorderRadius.circular(16),
      ),
      child: conversation.estAnonyme
          ? const Icon(
              Icons.person_outline,
              size: 22,
              color: _couleurTextePrincipal,
            )
          : CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: Text(
                conversation.initiale ??
                    conversation.titre.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _couleurAccent,
                ),
              ),
            ),
    );
  }
}
