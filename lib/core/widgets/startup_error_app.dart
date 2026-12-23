import 'package:flutter/material.dart';

/// Shown when the app cannot start, instead of a frozen splash screen.
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final language = WidgetsBinding.instance.platformDispatcher.locale;
    final (message, retry) = switch (language.languageCode) {
      'fr' => ('Bloom n’a pas pu démarrer.', 'Réessayer'),
      'es' => ('Bloom no pudo iniciarse.', 'Reintentar'),
      _ => ('Bloom couldn’t start.', 'Try again'),
    };

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(onPressed: onRetry, child: Text(retry)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
