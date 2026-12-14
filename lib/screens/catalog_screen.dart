import 'package:flutter/material.dart';

import '../models/sight.dart';
import '../widgets/catalog_card.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  static const items = <Sight>[
    Sight(
      id: '1',
      title: 'Гуппи',
      description: 'Яркая живородящая рыбка',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '2',
      title: 'Скалярия',
      description: 'Высокое тело и длинные плавники',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '3',
      title: 'Золотая рыбка',
      description: 'Декоративная форма карася',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '4',
      title: 'Неон',
      description: 'Голубая полоса вдоль тела',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '5',
      title: 'Петушок',
      description: 'Лабиринтовая рыбка',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '6',
      title: 'Коридорас',
      description: 'Донный сомик с усиками',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '7',
      title: 'Данио-рерио',
      description: 'Стройное полосатое тело',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
    Sight(
      id: '8',
      title: 'Меченосец',
      description: 'У самца удлинён нижний луч хвоста',
      imageUrl: 'assets/images/istockphoto-178152778-612x612.jpg',
      likeCount: 0,
    ),
  ];
  final liked = <String>{};
  bool only = false;

  void toggle(Sight item) {
    setState(() {
      if (!liked.add(item.id)) liked.remove(item.id);
    });
    final message = liked.contains(item.id)
        ? 'В избранное добавлено: '
        : 'Удалено из избранного: ';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message + item.title)));
  }

  @override
  Widget build(BuildContext context) {
    final visible = only
        ? items.where((s) => liked.contains(s.id)).toList()
        : items;
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог рыбок')),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Только избранные'),
            subtitle: Text('В избранном: ' + liked.length.toString()),
            value: only,
            onChanged: (v) => setState(() => only = v),
          ),
          Expanded(
            child: visible.isEmpty
                ? const Center(child: Text('В избранном пока пусто'))
                : ListView.builder(
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final item = visible[index];
                      final active = liked.contains(item.id);
                      return CatalogCard(
                        key: ValueKey(item.id),
                        sight: Sight(
                          id: item.id,
                          title: item.title,
                          description: item.description,
                          imageUrl: item.imageUrl,
                          isLiked: active,
                          likeCount: active ? 1 : 0,
                        ),
                        onLikePressed: () => toggle(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
