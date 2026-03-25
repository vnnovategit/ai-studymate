class ApiClient {
  Future<Map<String, dynamic>> get(String endpoint) async {
    return {'endpoint': endpoint, 'status': 'mocked'};
  }
}
