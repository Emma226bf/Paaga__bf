import 'package:flutter_test/flutter_test.dart';

import 'package:paaga_apk/main.dart';

void main() {
  testWidgets('Navigation et contenu de la page Accueil', (
    WidgetTester testeur,
  ) async {
    await testeur.pumpWidget(const ApplicationPaaga());
    await testeur.pumpAndSettle();

    // Vérifie les 5 libellés de la barre de navigation.
    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Santé'), findsOneWidget);
    expect(find.text('Découvrir'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);

    // Vérifie l'en-tête et les publications de la page Accueil.
    expect(find.text('Quoi de neuf ?'), findsOneWidget);
    expect(find.text('Un espace pour vous.'), findsOneWidget);
    expect(find.text('24 soutiens'), findsOneWidget);

    // Vérifie l'interaction sur le bouton de soutien.
    await testeur.tap(find.text('24 soutiens'));
    await testeur.pump();
    expect(find.text('25 soutiens'), findsOneWidget);

    // Appuie sur l'onglet Santé et vérifie l'affichage de la page Santé.
    await testeur.tap(find.text('Santé'));
    await testeur.pumpAndSettle();

    expect(find.text('Bonjour Aurelie,'), findsOneWidget);
    expect(find.text('DAH Aurelie'), findsOneWidget);
    expect(find.text('Suivis'), findsOneWidget);
    expect(find.text('Règles bientôt'), findsOneWidget);

    // Appuie sur l'onglet Découvrir et vérifie son contenu.
    await testeur.tap(find.text('Découvrir'));
    await testeur.pumpAndSettle();

    expect(find.text('Découvrir'), findsNWidgets(2));
    expect(find.text('Ouvrez de nouveaux horizons.'), findsOneWidget);
    expect(find.text('Pour vous'), findsOneWidget);
    expect(find.text('Bien-être'), findsOneWidget);

    // Appuie sur l'onglet Messages et vérifie le contenu et le filtrage.
    await testeur.tap(find.text('Messages'));
    await testeur.pumpAndSettle();

    expect(find.text('Mes messages'), findsOneWidget);
    expect(find.text('Des liens qui font du bien.'), findsOneWidget);
    expect(find.text('Anonyme #5692'), findsOneWidget);
    expect(find.text('KAMBOU Lea'), findsOneWidget);
    expect(find.text('Commentaire #Mariam'), findsOneWidget);

    await testeur.tap(find.text('Anonymes'));
    await testeur.pumpAndSettle();
    expect(find.text('Anonyme #5692'), findsOneWidget);
    expect(find.text('KAMBOU Lea'), findsNothing);

    // Appuie sur l'onglet Profil et vérifie l'affichage de la page Profil.
    await testeur.tap(find.text('Profil'));
    await testeur.pumpAndSettle();

    expect(find.text('Mon profil'), findsOneWidget);
    expect(find.text('Dah Aurelie'), findsOneWidget);
    expect(find.text('Modifier'), findsOneWidget);
    expect(find.text('Mon espace'), findsOneWidget);
    expect(find.text('Confidentialité'), findsOneWidget);
  });
}
