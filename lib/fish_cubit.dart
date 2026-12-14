// Александр Юрьевич Черников • Flutter • ДЗ 6
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'catalog.dart';
import 'fish.dart';
import 'fish_state.dart';

class FishCubit extends Cubit<FishState> {
  FishCubit({Catalog? source})
    : catalog = source ?? Catalog(),
      super(Loading());
  final Catalog catalog;
  StreamSubscription<List<Fish>>? _subscription;
  int _generation = 0;
  bool _closing = false;

  Future<void> load() async {
    if (_closing || isClosed) return;
    final generation = ++_generation;
    bool active() => !_closing && !isClosed && generation == _generation;
    void fail(Object error) {
      if (active())
        emit(
          Failed(
            'Не удалось загрузить каталог. Проверьте подключение и доступ.',
          ),
        );
    }

    emit(Loading());
    try {
      await _subscription?.cancel();
      if (!active()) return;
      _subscription = catalog.watch().listen((list) {
        if (active()) emit(Loaded(list));
      }, onError: fail);
    } catch (e) {
      fail(e);
    }
  }

  Future<void> add(Fish fish) => catalog.add(fish);
  @override
  Future<void> close() async {
    _closing = true;
    await _subscription?.cancel();
    return super.close();
  }
}
