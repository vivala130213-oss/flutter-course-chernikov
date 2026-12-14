import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/catalog.dart';
import 'package:flutter_application_1/fish.dart';
import 'package:flutter_application_1/fish_cubit.dart';
import 'package:flutter_application_1/fish_state.dart';

class FakeCatalog implements Catalog {
  final events = StreamController<List<Fish>>.broadcast(sync: true);
  int calls = 0;
  @override
  Stream<List<Fish>> watch() {
    calls++;
    return events.stream;
  }

  @override
  Future<void> add(Fish fish) async => events.add([fish]);

  @override
  Never get items => throw UnimplementedError();
}

void main() {
  test('Повторная загрузка, ошибка, восстановление и отписка', () async {
    final source = FakeCatalog();
    final cubit = FishCubit(source: source);
    expect(cubit.state, isA<Loading>());
    await Future.wait([cubit.load(), cubit.load()]);
    expect(source.calls, 1);
    source.events.addError(StateError('Ошибка'));
    expect(cubit.state, isA<Failed>());
    await cubit.load();
    await cubit.add(const Fish('1', 'Гуппи'));
    expect((cubit.state as Loaded).items.single.title, 'Гуппи');
    await cubit.close();
    expect(source.events.hasListener, isFalse);
    await source.events.close();
  });
  test('Закрытие во время загрузки не оставляет подписку', () async {
    final source = FakeCatalog();
    final cubit = FishCubit(source: source);
    await Future.wait([cubit.load(), cubit.close()]);
    expect(source.events.hasListener, isFalse);
    await source.events.close();
  });
}
