import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:book_finder/main.dart';

import 'package:book_finder/features/auth/providers/auth_provider.dart';
import 'package:book_finder/features/auth/repositories/auth_repository.dart';
import 'package:book_finder/features/auth/screens/login_screen.dart';

import 'package:book_finder/features/catalog/providers/catalog_provider.dart';
import 'package:book_finder/features/catalog/repositories/fake_book_repository.dart';
import 'package:book_finder/features/catalog/screens/catalog_screen.dart';

import 'package:book_finder/features/library/providers/library_provider.dart';
import 'package:book_finder/features/library/repositories/fake_library_repository.dart';
import 'package:book_finder/features/library/screens/library_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Login screen displays input fields', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(AuthRepository()),
        child: const MaterialApp(home: LoginScreen()),
      ),
    );

    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('Login form validates empty fields', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(AuthRepository()),
        child: const MaterialApp(home: LoginScreen()),
      ),
    );

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Enter a valid email'), findsOneWidget);
    expect(find.text('At least 6 characters'), findsOneWidget);
  });

  testWidgets('AuthGate shows login without token', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(AuthRepository())..initialize(),
        child: const MaterialApp(home: AuthGate()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Catalog displays fake books', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CatalogProvider(FakeBookRepository()),
        child: const MaterialApp(home: CatalogScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Books found: 6'), findsOneWidget);
    expect(find.text('Crime and Punishment'), findsOneWidget);
  });

  testWidgets('Library displays empty state', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => LibraryProvider(FakeLibraryRepository()),
        child: const MaterialApp(home: LibraryScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Add books from the catalog'), findsOneWidget);
  });
}
