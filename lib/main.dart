import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart'; // created by `flutterfire configure`
import 'screens/list_screen.dart';
import 'services/book_repository.dart';
import 'state/book_store.dart';
import 'state/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookStore(BookRepository())),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'My Books',
            theme: ThemeData(
              colorSchemeSeed: const Color(0xFF1F5F5B),
              brightness: Brightness.light,
            ),
            darkTheme: ThemeData(
              colorSchemeSeed: const Color(0xFF1F5F5B),
              brightness: Brightness.dark,
            ),
            themeMode: themeProvider.themeMode,
            home: const ListScreen(),
          );
        },
      ),
    );
  }
}