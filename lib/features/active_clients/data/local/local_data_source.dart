import 'package:injectable/injectable.dart';
import 'package:message_helper_project/core/error_handling/error_model.dart';
import 'package:message_helper_project/core/services/hive_storage_service.dart';
import 'package:message_helper_project/core/utils/clients_collision_mixin.dart';
import 'package:message_helper_project/features/active_clients/data/hive_adapters/client_adapter_model.dart';

abstract class ClientsDataSource {
  Future<List<ClientHiveModel>> addClient({required ClientHiveModel client});
  Future<List<ClientHiveModel>> fetchClients();
  Future<List<ClientHiveModel>> fetchArchiveClients();
  Future<List<ClientHiveModel>> deleteClient({required ClientHiveModel client});
  Future<List<ClientHiveModel>> archiveClient({
    required ClientHiveModel client,
  });
  Future<List<ClientHiveModel>> activateClient({
    required ClientHiveModel client,
  });
}

@Singleton(as: ClientsDataSource)
class ClientsDataSourceImpl
    with ClientFullNameLookupMixin
    implements ClientsDataSource {
  final HiveStorageService _hive;

  ClientsDataSourceImpl(this._hive);

  // ---------- приватные хелперы ----------
  Future<void> _putActive(ClientHiveModel c) =>
      _hive.put<ClientHiveModel>(boxActiveClients, c.id, c);

  Future<void> _putArchive(ClientHiveModel c) =>
      _hive.put<ClientHiveModel>(boxArchiveClients, c.id, c);

  Future<void> _deleteActive(String id) =>
      _hive.deleteTyped<ClientHiveModel>(boxActiveClients, id);

  Future<void> _deleteArchive(String id) =>
      _hive.deleteTyped<ClientHiveModel>(boxArchiveClients, id);

  Future<bool> _containsActive(String id) =>
      _hive.containsKeyTyped<ClientHiveModel>(boxActiveClients, id);

  Future<bool> _containsArchive(String id) =>
      _hive.containsKeyTyped<ClientHiveModel>(boxArchiveClients, id);

  @override
  Future<List<ClientHiveModel>> addClient({
    required ClientHiveModel client,
  }) async {
    try {
      final key = fullNameKey(client);
      if (await existsActiveByFullName(key)) {
        print('Коллизия в Активных');
        throw ClientConflictException(
          listType: ClientBucket.active,
          name: client.name,
          surname: client.surname,
        );
      }
      if (await existsArchiveByFullName(key)) {
        print('Коллизия в Архиве');
        throw ClientConflictException(
          listType: ClientBucket.archive,
          name: client.name,
          surname: client.surname,
        );
      }
      await _putActive(client);
      return await _fetchAllSorted();
    } catch (e) {
      if (e is ClientConflictException) rethrow;
      throw Exception('Failed to add client: $e');
    }
  }

  @override
  Future<List<ClientHiveModel>> fetchArchiveClients() async {
    try {
      return await _fetchAllSorted(forActive: false);
    } catch (e) {
      throw Exception('Failed to fetch archive clients: $e');
    }
  }

  @override
  Future<List<ClientHiveModel>> fetchClients() async {
    try {
      return await _fetchAllSorted();
    } catch (e) {
      throw Exception('Failed to fetch clients: $e');
    }
  }

  Future<List<ClientHiveModel>> _fetchAllSorted({bool forActive = true}) async {
    final list =
        forActive
            ? await _hive.values<ClientHiveModel>(boxActiveClients)
            : await _hive.values<ClientHiveModel>(boxArchiveClients);

    list.sort((a, b) {
      final s1 = a.surname.toLowerCase();
      final s2 = b.surname.toLowerCase();
      final bySurname = s1.compareTo(s2);
      if (bySurname != 0) return bySurname;
      final n1 = a.name.toLowerCase();
      final n2 = b.name.toLowerCase();
      return n1.compareTo(n2);
    });

    return list;
  }

  @override
  Future<List<ClientHiveModel>> archiveClient({
    required ClientHiveModel client,
  }) async {
    try {
      await _putArchive(client);
      await _deleteActive(client.id);
      return await _fetchAllSorted();
    } catch (e) {
      throw Exception('Failed to archive client: $e');
    }
  }

  @override
  Future<List<ClientHiveModel>> deleteClient({
    required ClientHiveModel client,
  }) async {
    try {
      await _deleteActive(client.id);
      return await _fetchAllSorted();
    } catch (e) {
      throw Exception('Failed to delete client: $e');
    }
  }

  @override
  Future<List<ClientHiveModel>> activateClient({
    required ClientHiveModel client,
  }) async {
    try {
      await _putActive(client);
      await _deleteArchive(client.id);
      return await _fetchAllSorted(forActive: false);
    } catch (e) {
      throw Exception('Failed to activate client: $e');
    }
  }

  @override
  HiveStorageService get hive => _hive;
}
