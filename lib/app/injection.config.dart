// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:climax/app/injection.dart' as _i693;
import 'package:climax/core/api/api_consumer.dart' as _i822;
import 'package:climax/core/api/app_interceptor.dart' as _i877;
import 'package:climax/core/api/dio_consumer.dart' as _i85;
import 'package:climax/features/home/data/datasources/home_local_data_source.dart'
    as _i1006;
import 'package:climax/features/home/data/datasources/home_remote_data_source.dart'
    as _i251;
import 'package:climax/features/home/data/repositories/home_repository.dart'
    as _i108;
import 'package:climax/features/home/logic/home/home_cubit.dart' as _i440;
import 'package:climax/features/onboarding/logic/on_barding_service.dart'
    as _i304;
import 'package:climax/features/search/data/datasources/search_remote_data_source.dart'
    as _i969;
import 'package:climax/features/search/data/repositories/search_repository.dart'
    as _i1053;
import 'package:climax/features/search/logic/search_cubit.dart' as _i414;
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_dotenv/flutter_dotenv.dart' as _i170;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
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
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    await gh.factoryAsync<_i170.DotEnv>(
      () => appModule.dotEnv,
      preResolve: true,
    );
    gh.lazySingleton<_i822.ApiConsumer>(() => appModule.apiConsumer);
    gh.lazySingleton<_i361.LogInterceptor>(() => appModule.logInterceptor);
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i877.AppInterceptor>(() => _i877.AppInterceptor());
    gh.lazySingleton<_i251.HomeRemoteDataSource>(
        () => _i251.HomeRemoteDataSource(gh<_i822.ApiConsumer>()));
    gh.lazySingleton<_i969.SearchRemoteDataSource>(
        () => _i969.SearchRemoteDataSource(gh<_i822.ApiConsumer>()));
    gh.factory<_i304.OnBardingService>(
        () => _i304.OnBardingService(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i85.DioConsumer>(
        () => _i85.DioConsumer(dio: gh<_i361.Dio>()));
    gh.lazySingleton<_i1006.HomeLocalDataSource>(
        () => _i1006.HomeLocalDataSource(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i108.HomeRepository>(() => _i108.HomeRepository(
          gh<_i251.HomeRemoteDataSource>(),
          gh<_i1006.HomeLocalDataSource>(),
        ));
    gh.lazySingleton<_i1053.SearchRepository>(
        () => _i1053.SearchRepository(gh<_i969.SearchRemoteDataSource>()));
    gh.lazySingleton<_i440.HomeCubit>(
        () => _i440.HomeCubit(gh<_i108.HomeRepository>()));
    gh.factory<_i414.SearchCubit>(
        () => _i414.SearchCubit(gh<_i1053.SearchRepository>()));
    return this;
  }
}

class _$AppModule extends _i693.AppModule {}
