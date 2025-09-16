// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/active_clients/data/local/local_data_source.dart'
    as _i830;
import '../../features/active_clients/data/repository_impl/clients_repository_impl.dart'
    as _i404;
import '../../features/active_clients/domain/repository/clients_repository.dart'
    as _i437;
import '../../features/active_clients/presentation/bloc/home_bloc.dart'
    as _i495;
import '../services/hive_storage_service.dart' as _i833;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await gh.singletonAsync<_i833.HiveStorageService>(
      () => _i833.HiveStorageService.create(),
      preResolve: true,
    );
    gh.singleton<_i830.ClientsDataSource>(
      () => _i830.ClientsDataSourceImpl(gh<_i833.HiveStorageService>()),
    );
    gh.singleton<_i437.ClientsRepository>(
      () => _i404.ClientsRepositoryImpl(gh<_i830.ClientsDataSource>()),
    );
    gh.lazySingleton<_i495.HomeBloc>(
      () => _i495.HomeBloc(gh<_i437.ClientsRepository>()),
    );
    return this;
  }
}
