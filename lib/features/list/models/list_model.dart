class ListModel {
  final List<String> _lists = [];

  List<String> get lists => _lists;

  void add(String value) => _lists.add(value);

  String remove() => _lists.removeLast();
}
