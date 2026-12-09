import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/providers/favorites_provider.dart';
import 'package:receptari/providers/language_provider.dart';
import 'package:receptari/screens/splash_screen.dart';
import 'package:receptari/services/notifications.dart';
import 'package:receptari/styles/app_styles.dart';

void main() {
  if (kReleaseMode) {
    debugPrint = (message, {wrapWidth}) {};
  } else {
    debugPrint = (message, {wrapWidth}) {
      final lines = '$message'.split('\n').map((line) => '[Receptari] $line');
      debugPrintThrottled(lines.join('\n'), wrapWidth: wrapWidth);
    };
  }
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (BuildContext context) => FavoritesProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => LanguageProvider(),
        ),
      ],
      child: const RecipeApp(),
    ),
  );
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>().language;
    return MaterialApp(
      navigatorKey: NotificationService.instance.navigatorKey,
      theme: ThemeData(
        fontFamily: GoogleFonts.lexend().fontFamily,
        appBarTheme: AppBarTheme(
          backgroundColor: AppStyles.primary,
          foregroundColor: AppStyles.onPrimary,
        ),
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: language == null ? null : Locale(language),
      home: SplashScreen(),
    );
  }
}
