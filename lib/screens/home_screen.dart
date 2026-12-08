import 'package:flutter/material.dart';

import '../models/user.dart';
import '../services/user_service.dart';
import '../widgets/user_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.favoriteIds,
    required this.onToggleFavorite,
  });

  final Set<int> favoriteIds;
  final ValueChanged<User> onToggleFavorite;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = UserService();
  late Future<List<User>> _users;

  @override
  void initState() {
    super.initState();
    _users = _service.fetchUsers();
  }

  void _retry() {
    setState(() {
      _users = _service.fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: Text(
            'Usuarios',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        Expanded(
          child: FutureBuilder<List<User>>(
            future: _users,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('No se pudieron cargar los usuarios.'),
                      TextButton(
                        onPressed: _retry,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                );
              }

              final users = snapshot.data ?? const <User>[];

              if (users.isEmpty) {
                return const Center(
                  child: Text('No hay usuarios disponibles.'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];

                  return UserCard(
                    user: user,
                    isFavorite: widget.favoriteIds.contains(user.id),
                    onToggleFavorite: () => widget.onToggleFavorite(user),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
