// Александр Юрьевич Черников • Flutter • ДЗ 6
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'catalog.dart';
import 'fish.dart';
import 'fish_state.dart';

class FishCubit extends Cubit<FishState> {
  FishCubit() : super(Loading());
  final catalog = Catalog();
  StreamSubscription<List<Fish>>? subscription;
  Future<void> load() async {
    emit(Loading());
    await subscription?.cancel();
    if (isClosed) return;
    subscription = catalog.watch().listen(
      (list) => emit(Loaded(list)),
      onError: (Object e) => emit(
        Failed('Не удалось загрузить каталог. Проверьте подключение и доступ.'),
      ),
    );
  }

  Future<void> add(Fish fish) => catalog.add(fish);
  @override
  Future<void> close() async {
    await subscription?.cancel();
    await super.close();
  }
}
