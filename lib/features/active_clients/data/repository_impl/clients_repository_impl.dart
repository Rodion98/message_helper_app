import 'package:injectable/injectable.dart';
import 'package:message_helper_project/features/active_clients/data/hive_adapters/client_adapter_model.dart';
import 'package:message_helper_project/features/active_clients/data/local/local_data_source.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';
import 'package:message_helper_project/features/active_clients/domain/repository/clients_repository.dart';
import 'package:uuid/uuid.dart';

@Singleton(as: ClientsRepository)
class ClientsRepositoryImpl implements ClientsRepository {
  final ClientsDataSource clientsDataSource;
  final _uuid = const Uuid();

  ClientsRepositoryImpl(this.clientsDataSource);

  @override
  Future<List<ClientEntity>> fetchClients() async {
    final models = await clientsDataSource.fetchClients();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ClientEntity>> addClient({
    required String name,
    required String surname,
    String? dateOfBirth,
  }) async {
    final clientModel = ClientHiveModel.fromEntity(
      ClientEntity(
        id: _uuid.v4(),
        name: name,
        surname: surname,
        dateOfBirth: dateOfBirth,
      ),
    );
    final models = await clientsDataSource.addClient(client: clientModel);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ClientEntity>> archiveClient({
    required ClientEntity client,
  }) async {
    final models = await clientsDataSource.archiveClient(
      client: ClientHiveModel.fromEntity(client),
    );
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ClientEntity>> deleteClient({
    required ClientEntity client,
  }) async {
    final models = await clientsDataSource.deleteClient(
      client: ClientHiveModel.fromEntity(client),
    );
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ClientEntity>> fetchArchiveClients() async {
    final models = await clientsDataSource.fetchArchiveClients();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ClientEntity>> activateClient({
    required ClientEntity client,
  }) async {
    final models = await clientsDataSource.activateClient(
      client: ClientHiveModel.fromEntity(client),
    );
    return models.map((model) => model.toEntity()).toList();
  }
}
