// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:ion_network_mobile/core/config/app_config.dart' as _i240;
import 'package:ion_network_mobile/core/di/injectable_module.dart' as _i282;
import 'package:ion_network_mobile/core/local/hive/hive_storage.dart' as _i217;
import 'package:ion_network_mobile/core/local/sqflite/app_database.dart'
    as _i74;
import 'package:ion_network_mobile/features/splash/data/datasources/splash_remote_datasource.dart'
    as _i106;
import 'package:ion_network_mobile/features/splash/data/repositories/splash_repository_impl.dart'
    as _i724;
import 'package:ion_network_mobile/features/splash/domain/repositories/splash_repository.dart'
    as _i986;
import 'package:ion_network_mobile/features/splash/domain/usecases/fetch_app_info_usecase.dart'
    as _i304;
import 'package:ion_network_mobile/features/splash/presentation/blocs/splash_bloc.dart'
    as _i90;
import 'package:ion_network_mobile/shared/flash/presentation/blocs/cubit/flash_cubit.dart'
    as _i220;
import 'package:ion_network_mobile/shared/theme/data/repositories/theme_repository.dart'
    as _i640;
import 'package:ion_network_mobile/shared/theme/presentation/blocs/cubit/theme_cubit.dart'
    as _i906;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.factory<_i220.FlashCubit>(() => _i220.FlashCubit());
    gh.lazySingleton<_i240.AppConfig>(() => _i240.AppConfig());
    gh.lazySingleton<_i217.HiveStorage>(() => _i217.HiveStorage());
    gh.lazySingleton<_i74.AppDatabase>(
      () => _i74.AppDatabase(),
      dispose: (i) => i.close(),
    );
    gh.lazySingleton<_i640.ThemeRepository>(
        () => _i640.ThemeRepository(gh<_i217.HiveStorage>()));
    gh.factory<_i906.ThemeCubit>(
        () => _i906.ThemeCubit(gh<_i640.ThemeRepository>()));
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio(
          gh<_i240.AppConfig>(),
          gh<_i217.HiveStorage>(),
        ));
    gh.lazySingleton<_i106.SplashRemoteDataSource>(
        () => _i106.SplashRemoteDataSourceImpl(gh<_i361.Dio>()));
    gh.lazySingleton<_i986.SplashRepository>(
        () => _i724.SplashRepositoryImpl(gh<_i106.SplashRemoteDataSource>()));
    gh.lazySingleton<_i304.FetchAppInfoUseCase>(
        () => _i304.FetchAppInfoUseCase(gh<_i986.SplashRepository>()));
    gh.factory<_i90.SplashBloc>(
        () => _i90.SplashBloc(gh<_i304.FetchAppInfoUseCase>()));
    return this;
  }
}

class _$RegisterModule extends _i282.RegisterModule {}
