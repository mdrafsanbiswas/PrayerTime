enum FailureType { network, parsing, unknown }

class Failure {
  const Failure({required this.message, required this.type});

  final String message;
  final FailureType type;
}
