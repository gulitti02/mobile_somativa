// Simple result wrapper
class Result {
  final bool success;
  final String message;
  final dynamic data;

  const Result({required this.success, required this.message, this.data});

  static Result ok([String message = '', dynamic data]) =>
      Result(success: true, message: message, data: data);
  static Result error(String message) =>
      Result(success: false, message: message);
}
