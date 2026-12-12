// Александр Юрьевич Черников • Flutter • ДЗ 6
import 'package:flutter/material.dart';

import 'fish.dart';
import 'fish_card.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'fish_cubit.dart';
import 'fish_state.dart';

import 'package:firebase_auth/firebase_auth.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final likes = <String>{};
  final title = TextEditingController(), description = TextEditingController();
  bool only = false, busy = false;
  final spinner = const Center(child: CircularProgressIndicator());
  Widget content() => BlocBuilder<FishCubit, FishState>(
    builder: (ctx, state) {
      if (state is Failed) return failure(ctx.read<FishCubit>().load);
      if (state is Loaded) return show(state.items);
      return spinner;
    },
  );

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    super.dispose();
  }

  void notify(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  Future<void> send() async {
    if (title.text.trim().isEmpty) {
      notify('Введите название');
      return;
    }
    final fish = Fish('', title.text.trim(), description.text.trim());
    setState(() => busy = true);
    try {
      await context.read<FishCubit>().add(fish);
      if (!mounted) return;
      title.clear();
      description.clear();
      setState(() => only = false);
      notify('Добавлено: ${fish.title}');
    } catch (_) {
      if (mounted) notify('Не удалось сохранить. Повторите попытку.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget failure(VoidCallback retry) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Ошибка загрузки. Проверьте сеть и права доступа.'),
        FilledButton(onPressed: retry, child: const Text('Обновить')),
      ],
    ),
  );
  Widget show(List<Fish> rows) {
    final visible = rows.where((f) => !only || likes.contains(f.id)).toList();
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 1 + (visible.isEmpty ? 1 : visible.length),
      itemBuilder: (_, i) {
        if (i == 0)
          return Column(
            children: [
              TextField(
                controller: title,
                enabled: !busy,
                maxLength: 100,
                decoration: const InputDecoration(labelText: 'Название'),
              ),
              TextField(
                controller: description,
                enabled: !busy,
                maxLength: 500,
                decoration: const InputDecoration(labelText: 'Описание'),
              ),
              FilledButton(
                onPressed: busy ? null : send,
                child: Text(busy ? 'Отправка…' : 'Отправить'),
              ),
              SwitchListTile(
                title: const Text('Только избранные'),
                subtitle: Text('В избранном: ${likes.length}'),
                value: only,
                onChanged: (v) => setState(() => only = v),
              ),
            ],
          );
        if (visible.isEmpty)
          return const Center(child: Text('Ничего не нашлось'));
        final f = visible[i - 1];
        return FishCard(
          key: ValueKey(f.id),
          fish: f,
          isLiked: likes.contains(f.id),
          toggle: () {
            setState(() {
              if (!likes.add(f.id)) likes.remove(f.id);
            });
            notify(
              likes.contains(f.id)
                  ? 'В избранном: ${f.title}'
                  : 'Удалено: ${f.title}',
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Каталог рыбок'),
      actions: [
        TextButton(
          onPressed: () => FirebaseAuth.instance.signOut(),
          child: const Text('Выйти'),
        ),
      ],
    ),
    body: SafeArea(child: content()),
  );
}
