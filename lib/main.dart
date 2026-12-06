import 'package:flutter/material.dart';

import 'onglets_principales/navigation_principale.dart';

void main() {
  runApp(const ApplicationPaaga());
}

class ApplicationPaaga extends StatelessWidget {
  const ApplicationPaaga({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PaaGa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9C544B),
          surface: const Color(0xFFFCF7F5),
        ),
      ),
      home: const NavigationPrincipale(),
    );
  }
}
