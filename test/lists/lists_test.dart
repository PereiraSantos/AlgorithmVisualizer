import 'package:algorithm_visualizer/features/list/models/list_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ListModel Tests', () {
    test('Deve iniciar com uma lista vazia', () {
      final listModel = ListModel();
      expect(listModel.lists, isEmpty);
    });

    test('Deve adicionar um item na lista com sucesso', () {
      final listModel = ListModel();

      listModel.add('Flutter');

      expect(listModel.lists.length, 1);
      expect(listModel.lists.first, 'Flutter');
    });

    // 3. Testando o método 'remove'
    test('Deve remover o último item adicionado na lista', () {
      final listModel = ListModel();

      listModel.add('Dart');
      listModel.add('Flutter');

      final itemRemovido = listModel.remove();

      expect(itemRemovido, 'Flutter');

      expect(listModel.lists.length, 1);
      expect(listModel.lists.last, 'Dart');
    });

    test('Deve lançar um erro ao tentar remover de uma lista vazia', () {
      final listModel = ListModel();

      expect(() => listModel.remove(), throwsStateError);
    });
  });
}
