enum ClientBucket { active, archive }

enum AppErrorCode { clientConflict, storage, network, unknown }

abstract class AppException implements Exception {
  final String? message;
  const AppException([this.message]);

  @override
  String toString() => message ?? "ошибка";
}

class ClientConflictException extends AppException {
  final ClientBucket listType;
  final String name;
  final String surname;
  final String? existingId;

  ClientConflictException({
    required this.listType,
    required this.name,
    required this.surname,
    this.existingId,
    String? message,
  }) : super(message);

  String toUserMessage() {
    final where =
        listType == ClientBucket.active ? 'активном списке' : 'архиве';
    return "Клиент '$surname $name' уже есть в $where.";
  }

  @override
  String toString() =>
      'ClientConflictException($surname $name, $listType, id=$existingId)';
}
