import 'package:message_helper_project/core/services/hive_storage_service.dart';
import 'package:message_helper_project/features/active_clients/data/hive_adapters/client_adapter_model.dart';

mixin ClientFullNameLookupMixin {
  HiveStorageService get hive;

  // Нормализация "части" имени/фамилии
  String normalizeNamePart(String s) =>
      s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  String fullNameKeyFrom({required String name, required String surname}) =>
      '${normalizeNamePart(surname)}|${normalizeNamePart(name)}';

  String fullNameKey(ClientHiveModel c) =>
      fullNameKeyFrom(name: c.name, surname: c.surname);

  Future<bool> existsByFullNameInBox({
    required String box,
    required String fullNameKey,
    String? ignoreId,
  }) async {
    final list = await hive.values<ClientHiveModel>(box);
    return list.any((c) {
      final sameKey =
          fullNameKey == fullNameKeyFrom(name: c.name, surname: c.surname);
      final notSelf = ignoreId == null || c.id != ignoreId;
      return sameKey && notSelf;
    });
  }

  Future<bool> existsActiveByFullName(String key, {String? ignoreId}) =>
      existsByFullNameInBox(
        box: boxActiveClients,
        fullNameKey: key,
        ignoreId: ignoreId,
      );

  Future<bool> existsArchiveByFullName(String key, {String? ignoreId}) =>
      existsByFullNameInBox(
        box: boxArchiveClients,
        fullNameKey: key,
        ignoreId: ignoreId,
      );
}
