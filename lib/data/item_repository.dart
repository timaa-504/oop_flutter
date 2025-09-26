import '../models/item.dart';

class ItemRepository {
  final List<Item> _items = [];
  int _currentId = 0;

  List<Item> getAll() => _items;

  void add(String name, String description) {
    _currentId++;
    _items.add(Item(id: _currentId, name: name, description: description));
  }

  void update(int id, String name, String description) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].name = name;
      _items[index].description = description;
    }
  }

  void delete(int id) {
    _items.removeWhere((item) => item.id == id);
  }
}
