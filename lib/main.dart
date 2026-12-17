import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import '/services/storage_service.dart';
import '/services/movie_service.dart';
import '/services/auth_service.dart';

import 'providers/auth_provider.dart';
import 'providers/movie_provider.dart';
import 'providers/watchlist_provider.dart';
import 'providers/rating_provider.dart';
import 'providers/movie_details_provider.dart';
import 'providers/movie_activity_provider.dart';
import 'providers/locale_provider.dart';

import 'routing/router.dart';
import 'theme.dart';
import 'l10n/generated/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  final storage = await StorageService.create();
  final movieService = MovieService();

  final authProvider = AuthProvider(AuthService());
  final localeProvider = LocaleProvider(storage);

  await localeProvider.initialize();

  final router = createRouter(authProvider);

  debugPrint('TMDB token loaded: ${MovieService.hasAccessToken}');

  runApp(
    MyApp(
      storage: storage,
      movieService: movieService,
      authProvider: authProvider,
      localeProvider: localeProvider,
      router: router,
    ),
  );
}

class MyApp extends StatelessWidget {
  final StorageService storage;
  final MovieService movieService;
  final AuthProvider authProvider;
  final LocaleProvider localeProvider;
  final GoRouter router;

  const MyApp({
    super.key,
    required this.storage,
    required this.movieService,
    required this.authProvider,
    required this.localeProvider,
    required this.router,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),

        ChangeNotifierProvider.value(value: localeProvider),

        ChangeNotifierProvider(create: (_) => MovieProvider(movieService)),

        ChangeNotifierProvider(
          create: (_) => WatchlistProvider(storage)..initialize(),
        ),

        ChangeNotifierProvider(create: (_) => RatingProvider(storage)),

        ChangeNotifierProvider(
          create: (_) => MovieDetailsProvider(movieService: movieService),
        ),

        ChangeNotifierProvider(create: (_) => MovieActivityProvider(storage)),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, child) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'PlotTwist',
            theme: AppTheme.darkTheme,
            routerConfig: router,

            // Current app language
            locale: localeProvider.locale,

            // Supported languages
            supportedLocales: AppLocalizations.supportedLocales,

            // Flutter localization delegates
            localizationsDelegates: AppLocalizations.localizationsDelegates,
          );
        },
      ),
    );
  }
}
