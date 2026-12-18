class Failure {
  final int code; //200, 201, 303, 400, 404, 500 so on
  final String message; // success or error

  Failure({required this.code, required this.message});
}
