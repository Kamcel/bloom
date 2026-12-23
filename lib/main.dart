import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/core/widgets/startup_error_app.dart';
import 'package:bloom/core/sync/account_session.dart';
import 'package:flutter/foundation.dart';

import 'dart:async';

import 'package:bloom/core/models/app_language.dart';
import 'package:bloom/core/providers/app_language_provider.dart';
import 'package:bloom/core/router/app_router.dart';
import 'package:bloom/core/theme/app_responsiveness.dart';
import 'package:bloom/core/theme/app_theme.dart';
import 'package:bloom/core/theme/theme_provider.dart';
import 'package:bloom/core/theme/theme_state.dart';
import 'package:bloom/core/widgets/app_lock_gate.dart';
import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_sync.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Keep error details out of the device log in release builds.
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  try {
    await dotenv.load(fileName: '.env');

    await Supabase.initialize(
      url: dotenv.env['SUPABASE_URL']!,
      publishableKey: dotenv.env['SUPABASE_PUBLISHABLE_KEY']!,
    );
  } catch (error) {
    debugPrint('[Bloom][Startup] $error');
    FlutterNativeSplash.remove();
    runApp(StartupErrorApp(onRetry: () => unawaited(main())));
    return;
  }

  final router = createRouter();

  runApp(ProviderScope(child: BloomApp(router: router)));
}

class BloomApp extends ConsumerStatefulWidget {
  const BloomApp({super.key, required this.router});

  final GoRouter router;

  @override
  ConsumerState<BloomApp> createState() => _BloomAppState();
}

class _BloomAppState extends ConsumerState<BloomApp>
    with WidgetsBindingObserver {
  final _account = AccountSession();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ref.listenManual(appDatabaseProvider, (previous, next) {
      unawaited(_account.open(next));
    }, fireImmediately: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(syncPendingExperienceSubmissions(ref));
      unawaited(_account.syncNow());
    }
  }

  @override
  void dispose() {
    _account.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(themeProvider).value ?? const ThemeState();
    final languageState = ref.watch(appLanguageControllerProvider);
    final selectedLanguage = languageState.value ?? AppLanguage.english;

    // Retry pending submissions when connectivity becomes available.
    ref.listen(connectivityChangesProvider, (previous, next) {
      next.whenData((results) {
        final hasConnection = results.any(
          (result) => result != ConnectivityResult.none,
        );

        if (hasConnection) {
          unawaited(syncPendingExperienceSubmissions(ref));
          unawaited(_account.syncNow());
        }
      });
    });

    // Retry pending submissions when a mother signs in.
    ref.listen(authStateChangesProvider, (previous, next) {
      next.whenData((authEvent) {
        if (authEvent.event == AuthChangeEvent.signedIn &&
            authEvent.user != null) {
          unawaited(syncPendingExperienceSubmissions(ref));
        }
      });
    });

    return MaterialApp.router(
      title: 'Bloom',
      debugShowCheckedModeBanner: false,

      // Localization
      locale: Locale(selectedLanguage.code),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeState.themeMode,
      routerConfig: widget.router,
      builder: (context, child) {
        return AppLockGate(
          child: AppResponsiveness.wrap(
            context,
            child,
            userTextScale: themeState.textScale,
          ),
        );
      },
    );
  }
}
