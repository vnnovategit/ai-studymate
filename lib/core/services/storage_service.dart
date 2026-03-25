class StorageService {
  final Map<String, dynamic> _store = {};

  T? read<T>(String key) => _store[key] as T?;

  void write(String key, dynamic value) {
    _store[key] = value;
  }
}
