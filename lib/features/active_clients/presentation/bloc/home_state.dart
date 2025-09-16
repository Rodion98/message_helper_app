part of 'home_bloc.dart';

final class HomeState {
  final HomeEventState eventState;
  final HomeStateModel dataState;

  const HomeState({required this.eventState, required this.dataState});

  bool get isLoading => eventState is ProcessingHomeEventState;

  HomeState copyWith({HomeEventState? eventState, HomeStateModel? dataState}) {
    return HomeState(
      eventState: eventState ?? this.eventState,
      dataState: dataState ?? this.dataState,
    );
  }

  HomeState setData(HomeStateModel stateData) {
    return HomeState(dataState: stateData, eventState: eventState);
  }

  HomeState setEventState(HomeEventState eventState) {
    return HomeState(eventState: eventState, dataState: dataState);
  }

  factory HomeState.init() => HomeState(
    dataState: HomeStateModel.empty(),
    eventState: DefaultHomeEventState(),
  );
}

@freezed
abstract class HomeStateModel with _$HomeStateModel {
  const factory HomeStateModel({
    @Default([]) List<ClientEntity> activeClients,
    @Default([]) List<ClientEntity> archiveClients,
  }) = _HomeStateModel;

  factory HomeStateModel.empty() => const HomeStateModel();
}
