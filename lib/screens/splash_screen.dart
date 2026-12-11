import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:receptari/firebase_options.dart';
import 'package:receptari/l10n/app_localizations.dart';
import 'package:receptari/providers/favorites_provider.dart';
import 'package:receptari/providers/language_provider.dart';
import 'package:receptari/screens/home_screen.dart';
import 'package:receptari/services/notifications.dart';
import 'package:receptari/services/preferences.dart';
import 'package:receptari/styles/app_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String status = "Arrencant aplicació";
  String version = "";

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 8,
          children: [
            Image.asset('assets/icon/icon_foreground.png'),
            Text("Receptari", style: AppStyles.mainTitle),
            Text(version, style: AppStyles.smallWhiteText),
            AppStyles.bigSeparator,
            Text(status, style: AppStyles.mediumWhiteText),
          ],
        ),
      ),
    );
  }

  Future<void> init() async {
    final info = await PackageInfo.fromPlatform();
    version = info.version;
    setState(() {});
    await Preferences.instance.init();
    if (!mounted) return;
    final l = AppLocalizations.of(context);
    context.read<LanguageProvider>().init();
    status = l.initializingDatabase;
    setState(() {});
    await Hive.initFlutter();
    await Hive.openBox('favorites');
    await Hive.openBox('cache');
    if (!mounted) return;
    status = l.loadingFavorites;
    setState(() {});
    context.read<FavoritesProvider>().init();
    status = l.initializingBackend;
    setState(() {});
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    final token = await FirebaseMessaging.instance.getToken();
    debugPrint("Token FCM: $token");
    await NotificationService.instance.init();
    if (!mounted) return;
    //Miramos si el usario está loginado
    if (FirebaseAuth.instance.currentUser == null) {
      //No está autenticado. Vamos al login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => SignInScreen(
            providers: [EmailAuthProvider()],
            actions: [
              AuthStateChangeAction<SignedIn>((context, state) {
                //Navegar a home
                navigateHome(context);
              }),
              AuthStateChangeAction<UserCreated>((context, state) {
                //Navegar a home
                navigateHome(context);
              }),
            ],
          ),
        ),
      );
    } else {
      //Sí está autenticado. Vamos a la Home
      navigateHome(context);
    }
  }

  void navigateHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
    NotificationService.instance.openInitialMessage();
  }
}
