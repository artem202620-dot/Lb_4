import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'categories_screen.dart';
import 'books_screen.dart';
import '../providers/theme_provider.dart';

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});
  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    Widget page = const CategoriesScreen();
    String title = 'Genres';

    if (_index == 1) {
      page = const BooksScreen();
      title = 'All Books';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () => ref.read(themeProvider.notifier).toggleTheme(),
            icon: Icon(
              ref.watch(themeProvider) == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),
      body: page,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (i) => setState(() => _index = i),
        currentIndex: _index,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Genres'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Books'),
        ],
      ),
    );
  }
}
