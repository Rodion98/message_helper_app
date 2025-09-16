import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:message_helper_project/core/error_handling/error_model.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';
import 'package:message_helper_project/features/active_clients/domain/repository/clients_repository.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

@lazySingleton
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ClientsRepository clientsRepository;
  HomeBloc(this.clientsRepository) : super(HomeState.init()) {
    on<HomeEvent>(
      (event, emit) => switch (event) {
        final _FetchClients event => fetchClients(event, emit, event.listType),
        final _AddClient event => addClient(event, emit),
        final _DeleteClient event => deleteClient(event, emit),
        final _ArchiveClient event => archiveClient(event, emit),
        final _ActivateClient event => activateClient(event, emit),
      },
    );
  }

  Future<void> activateClient(event, Emitter<HomeState> emit) async {
    log('Начало активации клиента');
    log(
      'Длина архивированного списка перед началом активации  ${state.dataState.archiveClients.length}',
    );
    try {
      final clients = await clientsRepository.activateClient(
        client: event.client,
      );
      log('Длина списка после удаления ${clients.length}');
      emit(
        state.copyWith(
          dataState: state.dataState.copyWith(archiveClients: clients),
          eventState: DefaultHomeEventState(),
        ),
      );
    } catch (e) {
      emit(state.setEventState(ErrorHomeEventState(error: e)));
    }
  }

  Future<void> deleteClient(event, Emitter<HomeState> emit) async {
    log('Начало удаления');
    log('Длина списка перед удаления ${state.dataState.activeClients.length}');
    try {
      final clients = await clientsRepository.deleteClient(
        client: event.client,
      );
      log('Длина списка после удаления ${clients.length}');
      emit(
        state.copyWith(
          dataState: state.dataState.copyWith(activeClients: clients),
          eventState: DefaultHomeEventState(),
        ),
      );
    } catch (e) {
      emit(state.setEventState(ErrorHomeEventState(error: e)));
    }
  }

  Future<void> archiveClient(event, Emitter<HomeState> emit) async {
    log('Начало архивирования');
    log(
      'Длина списка перед архивирование ${state.dataState.activeClients.length}',
    );
    try {
      final clients = await clientsRepository.archiveClient(
        client: event.client,
      );
      log('Длина списка после удаления ${clients.length}');
      emit(
        state.copyWith(
          dataState: state.dataState.copyWith(activeClients: clients),
          eventState: DefaultHomeEventState(),
        ),
      );
    } catch (e) {
      emit(state.setEventState(ErrorHomeEventState(error: e)));
    }
  }

  Future<void> addClient(event, Emitter<HomeState> emit) async {
    try {
      final clients = await clientsRepository.addClient(
        name: event.name,
        surname: event.surname,
        dateOfBirth: event.dateOfBirth,
      );
      emit(
        state.copyWith(
          dataState: state.dataState.copyWith(activeClients: clients),
          eventState: DefaultHomeEventState(),
        ),
      );
    }
    // on ClientConflictException catch (e) {
    // print(e.message);
    // emit(state.copyWith(eventState: ErrorHomeEventState(error: e)));
    // }
    catch (e) {
      print('Ошибка ${e.toString()}');
      emit(state.copyWith(eventState: ErrorHomeEventState(error: e)));
    }
  }

  Future<void> fetchClients(
    event,
    Emitter<HomeState> emit,
    ListType listType,
  ) async {
    log('Стягиваем список $listType');
    try {
      List<ClientEntity> clients = [];
      late final HomeStateModel newState;
      switch (listType) {
        case ListType.active:
          clients = await clientsRepository.fetchClients();
          newState = state.dataState.copyWith(activeClients: clients);

        case ListType.archive:
          clients = await clientsRepository.fetchArchiveClients();
          newState = state.dataState.copyWith(archiveClients: clients);
      }
      emit(
        state.copyWith(
          dataState: newState,
          eventState: DefaultHomeEventState(),
        ),
      );
    } catch (e) {
      emit(state.setEventState(ErrorHomeEventState(error: e)));
    }
  }
}
