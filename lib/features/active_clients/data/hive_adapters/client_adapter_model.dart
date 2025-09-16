import 'package:hive_ce/hive.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';

part 'client_adapter_model.g.dart';

@HiveType(typeId: 0)
class ClientHiveModel extends HiveObject {
  ClientHiveModel({
    required this.id,
    required this.name,
    required this.surname,
    this.dateOfBirth,
  });

  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String surname;

  @HiveField(3)
  String? dateOfBirth;

  factory ClientHiveModel.fromEntity(ClientEntity entity) {
    return ClientHiveModel(
      name: entity.name,
      id: entity.id,
      surname: entity.surname,
      dateOfBirth: entity.dateOfBirth,
    );
  }

  // factory ClientAdapter.fromModel(CharacterLocationModel model) {
  //   return ClientAdapter(name: model.name, url: model.url);
  // }

  ClientEntity toEntity() {
    return ClientEntity(
      dateOfBirth: dateOfBirth,
      id: id,
      name: name,
      surname: surname,
    );
  }
}
