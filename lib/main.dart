import 'package:bloom/core/router/app_router.dart'; // adjust if createRouter is in a different file
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_responsiveness.dart';
import 'package:bloom/core/theme/app_theme.dart';
import 'package:bloom/core/theme/theme_provider.dart';
import 'package:bloom/core/theme/theme_state.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    publishableKey: dotenv.env['SUPABASE_PUBLISHABLE_KEY']!,
  );

  final router = createRouter();

  runApp(ProviderScope(child: BloomApp(router: router)));
}

class BloomApp extends ConsumerWidget {
  const BloomApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider).value ?? const ThemeState();

    ref.listen(authControllerProvider, (previous, next) {
      next.maybeWhen(
        passwordRecovery: (_) {
          router.go(Routes.createNewPasswordScreen);
        },
        orElse: () {},
      );
    });

    return MaterialApp.router(
      title: 'Bloom',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeState.themeMode,
      routerConfig: router,
      builder: (context, child) => AppResponsiveness.wrap(
        context,
        child,
        userTextScale: themeState.textScale,
      ),
    );
  }
}
