// ignore_for_file: public_member_api_docs, sort_constructors_first
class ApiException implements Exception {
  final String body;
  final int statusCode;

  ApiException(this.body, this.statusCode);

  @override
  String toString() {
    return 'MinhaExcecao: $body';
  }
}
