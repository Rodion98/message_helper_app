// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_adapter_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ClientHiveModelAdapter extends TypeAdapter<ClientHiveModel> {
  @override
  final typeId = 0;

  @override
  ClientHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ClientHiveModel(
      id: fields[0] as String,
      name: fields[1] as String,
      surname: fields[2] as String,
      dateOfBirth: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ClientHiveModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.surname)
      ..writeByte(3)
      ..write(obj.dateOfBirth);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClientHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
