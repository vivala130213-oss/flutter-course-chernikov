import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fish.dart';

void main() {
  test('Чтение id и отправка только содержимого карточки', () {
    final f = Fish.fromJson({
      'id': 'a1',
      'title': 'Гуппи',
      'description': 'Яркая рыбка',
    });
    expect(f.id, 'a1');
    expect(f.toJson(), {'title': 'Гуппи', 'description': 'Яркая рыбка'});
  });
  test('Описание необязательно', () {
    expect(Fish.fromJson({'id': '7', 'title': 'Неон'}).description, isEmpty);
  });
}
