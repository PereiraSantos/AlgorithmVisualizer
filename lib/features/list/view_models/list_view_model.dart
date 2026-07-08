import 'package:algorithm_visualizer/features/list/models/list_model.dart';
import 'package:flutter/material.dart';

class ListViewModel extends ChangeNotifier {
  final TextEditingController valueController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final ListModel listModel = ListModel();
  final List<String> list = ['Número', 'Texto', 'Tudo'];

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'O valor não pode ser vazio.';
    }

    return null;
  }

  add() {
    if (formKey.currentState!.validate()) {
      listModel.lists.add(valueController.text);

      notifyListeners();

      valueController.clear();
    }
  }

  remove() {
    if (listModel.lists.isEmpty) return;

    listModel.lists.removeLast();

    notifyListeners();
  }
}
