import 'package:flutter/material.dart';
import '../models/user.dart';
import 'home_screen.dart';
import 'about_screen.dart';
import 'favorites_screen.dart';
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const _titles = ['Directorio de usuarios', 'Favoritos', 'Acerca de'];


final Map<int, User> _favorites = {};

void _toggleFavorite(User user) {
  setState(() {
    if (_favorites.containsKey(user.id)) {
      _favorites.remove(user.id);
    } else {
      _favorites[user.id] = user;
    }
  });
}

List<Widget> get _pages => [
  HomeScreen(
    favoriteIds: _favorites.keys.toSet(),
    onToggleFavorite: _toggleFavorite,
  ),
  FavoritesScreen(
    users: _favorites.values.toList(),
    onRemoveFavorite: _toggleFavorite,
  ),
  const AboutScreen(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      body: _pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
    ? FloatingActionButton(
        tooltip: 'Información del directorio',
        onPressed: () {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text('El directorio todavía está en preparación.'),
              ),
            );
        },
        child: const Icon(Icons.info_outline),
      )
    : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Acerca de',
          ),
        ],
      ),
    );
  }
}
