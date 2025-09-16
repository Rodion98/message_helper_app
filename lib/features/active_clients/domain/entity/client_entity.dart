import 'package:message_helper_project/features/active_clients/presentation/bloc/home_bloc.dart';

enum ListType {
  active,
  archive;

  const ListType();

  List<ClientEntity> clients(HomeBloc bloc) {
    switch (this) {
      case ListType.active:
        return bloc.state.dataState.activeClients;
      case ListType.archive:
        return bloc.state.dataState.archiveClients;
    }
  }

  String get titleForAppBar => switch (this) {
    ListType.active => 'Активные',
    ListType.archive => 'В архиве',
  };
}

class ClientEntity {
  final String id;
  final String name;
  final String surname;
  final String? dateOfBirth;

  ClientEntity({
    this.dateOfBirth,
    required this.id,
    required this.name,
    required this.surname,
  });
}
