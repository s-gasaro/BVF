import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/startup_provider.dart';
import 'providers/opportunity_provider.dart';
import 'providers/application_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/language_provider.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const KlikkApp());
}

// BVF brand colors
const bvfNavy = Color(0xFF101F63);
const bvfBrick = Color(0xFF8A3A3A);
const bvfBg = Color(0xFFF4F5F8);
const bvfBar = Color(0xFFECEEF2);
const bvfDarkBg = Color(0xFF0C1330);

class KlikkApp extends StatelessWidget {
  const KlikkApp({super.key});

  static ElevatedButtonThemeData _buttonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: bvfNavy,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        textStyle: GoogleFonts.nunito(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => StartupProvider()),
        ChangeNotifierProvider(create: (_) => OpportunityProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'BVF',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.mode,
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: bvfBg,
              colorScheme: ColorScheme.fromSeed(
                seedColor: bvfNavy,
                primary: bvfNavy,
                secondary: bvfBrick,
              ),
              textTheme: GoogleFonts.nunitoTextTheme(),
              appBarTheme: const AppBarTheme(
                backgroundColor: bvfBar,
                foregroundColor: bvfNavy,
                elevation: 0,
                centerTitle: true,
              ),
              navigationBarTheme: NavigationBarThemeData(
                backgroundColor: bvfBar,
                indicatorColor: bvfNavy.withOpacity(0.12),
              ),
              elevatedButtonTheme: _buttonTheme(),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: bvfDarkBg,
              colorScheme: ColorScheme.fromSeed(
                seedColor: bvfNavy,
                brightness: Brightness.dark,
                secondary: bvfBrick,
              ),
              textTheme: GoogleFonts.nunitoTextTheme(
                ThemeData(brightness: Brightness.dark).textTheme,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: bvfDarkBg,
                foregroundColor: Colors.white,
                elevation: 0,
                centerTitle: true,
              ),
              elevatedButtonTheme: _buttonTheme(),
            ),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}