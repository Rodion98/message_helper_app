part of 'home_bloc.dart';

sealed class HomeEvent {
  const HomeEvent._();
  factory HomeEvent.fetchClients({required ListType listType}) = _FetchClients;
  // factory HomeEvent.fetchArchiveClients() = _FetchArchiveClients;
  factory HomeEvent.deleteClient({required ClientEntity client}) =
      _DeleteClient;
  factory HomeEvent.archiveClient({required ClientEntity client}) =
      _ArchiveClient;
  factory HomeEvent.activateClient({required ClientEntity client}) =
      _ActivateClient;
  factory HomeEvent.addClient({
    required String name,
    required String surname,
    String? dateOfBirth,
  }) = _AddClient;
}

final class _DeleteClient extends HomeEvent {
  final ClientEntity client;
  const _DeleteClient({required this.client}) : super._();
}

final class _ArchiveClient extends HomeEvent {
  final ClientEntity client;
  const _ArchiveClient({required this.client}) : super._();
}

final class _FetchClients extends HomeEvent {
  final ListType listType;
  const _FetchClients({required this.listType}) : super._();
}

final class _ActivateClient extends HomeEvent {
  final ClientEntity client;
  const _ActivateClient({required this.client}) : super._();
}

final class _AddClient extends HomeEvent {
  final String name;
  final String surname;
  final String? dateOfBirth;
  const _AddClient({
    required this.name,
    required this.surname,
    this.dateOfBirth,
  }) : super._();
}

sealed class HomeEventState {}

final class DefaultHomeEventState extends HomeEventState {}

final class ProcessingHomeEventState extends HomeEventState {}

final class ErrorHomeEventState extends HomeEventState {
  final Object error;
  ErrorHomeEventState({required this.error});
}
