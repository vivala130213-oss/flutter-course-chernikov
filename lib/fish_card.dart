// Александр Юрьевич Черников • Flutter • ДЗ 4
import 'package:flutter/material.dart';

import 'fish.dart';

class FishCard extends StatelessWidget {
  final Fish fish;
  final bool isLiked;
  final VoidCallback toggle;
  const FishCard({
    super.key,
    required this.fish,
    required this.isLiked,
    required this.toggle,
  });
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: const CircleAvatar(child: Icon(Icons.water)),
      title: Text(fish.title),
      subtitle: fish.description.isEmpty ? null : Text(fish.description),
      trailing: IconButton(
        onPressed: toggle,
        tooltip: isLiked ? 'Убрать из избранного' : 'В избранное',
        icon: Icon(
          isLiked ? Icons.favorite : Icons.favorite_outline,
          color: isLiked ? Colors.red : null,
        ),
      ),
    ),
  );
}
