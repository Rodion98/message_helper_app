import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';

abstract interface class ClientsRepository {
  Future<List<ClientEntity>> fetchClients();
  Future<List<ClientEntity>> fetchArchiveClients();
  Future<List<ClientEntity>> addClient({
    required String name,
    required String surname,
    String? dateOfBirth,
  });
  Future<List<ClientEntity>> deleteClient({required ClientEntity client});
  Future<List<ClientEntity>> archiveClient({required ClientEntity client});
  Future<List<ClientEntity>> activateClient({required ClientEntity client});
}
