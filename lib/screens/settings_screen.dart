import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/book_store.dart';
import '../state/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bookStore = context.read<BookStore>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Appearance', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            _ThemeToggle(
              isDark: themeProvider.isDarkMode,
              onToggle: (value) {
                themeProvider.setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
              },
            ),
            const Spacer(),
            const Text('Sort by author', style: TextStyle(fontSize: 16)),
            SwitchListTile(
              title: const Text('Sort by author'),
              value: bookStore.sortByAuthor,
              onChanged: bookStore.setSortByAuthor,
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeToggle extends StatefulWidget {
  final bool isDark;
  final Function(bool) onToggle;

  const _ThemeToggle({
    required this.isDark,
    required this.onToggle,
  });

  @override
  State<_ThemeToggle> createState() => _ThemeToggleState();
}

class _ThemeToggleState extends State<_ThemeToggle> {
  late bool _isDark;

  @override
  void initState() {
    super.initState();
    _isDark = widget.isDark;
  }

  void _toggleTheme(bool value) {
    setState(() {
      _isDark = value;
    });
    widget.onToggle(value);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        _isDark ? Icons.dark_mode : Icons.light_mode,
        color: _isDark ? Colors.white : Colors.black87,
      ),
      title: Text(_isDark ? 'Dark mode' : 'Light mode'),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => _toggleTheme(!_isDark),
    );
  }
}