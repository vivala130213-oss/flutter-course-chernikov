// Александр Юрьевич Черников • Flutter • ДЗ 6
import 'fish.dart';

sealed class FishState {}

class Loading extends FishState {}

class Loaded extends FishState {
  final List<Fish> items;
  Loaded(this.items);
}

class Failed extends FishState {
  final String message;
  Failed(this.message);
}
