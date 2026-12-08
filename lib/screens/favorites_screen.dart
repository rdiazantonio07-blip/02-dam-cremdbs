import 'package:flutter/material.dart';

import '../models/user.dart';
import '../widgets/user_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.users,
    required this.onRemoveFavorite,
  });

  final List<User> users;
  final ValueChanged<User> onRemoveFavorite;

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) {
      return const Center(child: Text('Aún no hay favoritos'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];

        return UserCard(
          user: user,
          isFavorite: true,
          onToggleFavorite: () => onRemoveFavorite(user),
        );
      },
    );
  }
}