import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/about_screen.dart';
import 'core/home_screen.dart';
import 'core/settings_screen.dart';

import 'features/auth/providers/auth_provider.dart';
import 'features/auth/repositories/auth_repository.dart';
import 'features/auth/screens/login_screen.dart';

import 'features/catalog/providers/catalog_provider.dart';
import 'features/catalog/repositories/api_book_repository.dart';
import 'features/catalog/repositories/fake_book_repository.dart';

import 'features/library/providers/library_provider.dart';
import 'features/library/repositories/fake_library_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(AuthRepository())..initialize(),
        ),
        ChangeNotifierProvider(
          create: (_) => CatalogProvider(
            useFakes ? FakeBookRepository() : ApiBookRepository(),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => LibraryProvider(FakeLibraryRepository())..loadBooks(),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()..load()),
      ],
      child: const BookFinderApp(),
    );
  }
}

class BookFinderApp extends StatelessWidget {
  const BookFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'BookFinder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: theme.isDark ? ThemeMode.dark : ThemeMode.light,
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.isInitializing) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (auth.isAuthenticated) {
      return const HomeScreen();
    }

    return const LoginScreen();
  }
}
