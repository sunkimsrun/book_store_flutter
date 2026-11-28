// Main entry point for the Book Store Flutter application.
import 'package:flutter/material.dart';
import 'models/book.dart';
import 'screens/account_screen.dart';
import 'screens/book_detail_screen.dart';
import 'screens/complete_profile_screen.dart';
import 'screens/contact_us_screen.dart';
import 'screens/create_account_screen.dart';
import 'screens/home_screen.dart';
import 'screens/landing_screen.dart';
import 'screens/language_screen.dart';
import 'screens/login_screen.dart';
import 'screens/privacy_policy_screen.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BookStoreApp());
}

/// Root widget hosting state scope and route table.
class BookStoreApp extends StatefulWidget {
  const BookStoreApp({super.key});

  @override
  State<BookStoreApp> createState() => _BookStoreAppState();
}

class _BookStoreAppState extends State<BookStoreApp> {
  late final AppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = AppState();
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      appState: _appState,
      child: MaterialApp(
        title: 'Book Store',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        routes: {
          '/': (context) => const LandingScreen(),
          '/language': (context) => const LanguageScreen(),
          '/login': (context) => const LoginScreen(),
          '/create-account': (context) => const CreateAccountScreen(),
          '/complete-profile': (context) => const CompleteProfileScreen(),
          '/welcome': (context) => const WelcomeScreen(),
          '/home': (context) => const HomeScreen(),
          '/account': (context) => const AccountScreen(),
          '/privacy': (context) => const PrivacyPolicyScreen(),
          '/contact': (context) => const ContactUsScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/book-detail') {
            final book = settings.arguments as Book;
            return MaterialPageRoute(
              builder: (context) => BookDetailScreen(book: book),
              settings: settings,
            );
          }
          return null;
        },
      ),
    );
  }
}
