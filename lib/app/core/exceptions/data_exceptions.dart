class DataExceptions implements Exception {
  DataExceptions({required this.message});
  final String message;

  @override
  String toString() => 'DataException: $message';
}
