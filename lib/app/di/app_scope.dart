// lib/core/app_scope.dart
import 'package:climax/core/api/app_interceptor.dart';
import 'package:climax/core/api/dio_consumer.dart';
import 'package:climax/features/home/data/datasources/home_local_data_source.dart';
import 'package:climax/features/home/data/datasources/home_remote_data_source.dart';
import 'package:climax/features/home/data/repositories/home_repository.dart';
import 'package:climax/features/home/logic/home/home_cubit.dart';
import 'package:climax/features/onboarding/logic/on_barding_service.dart';
import 'package:climax/features/search/data/datasources/search_remote_data_source.dart';
import 'package:climax/features/search/data/repositories/search_repository.dart';
import 'package:climax/features/search/logic/search_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yx_scope/yx_scope.dart';

class AppScopeContainer extends ScopeContainer {
  // External
  late SharedPreferences sharedPreferences;

  late final sharedPreferencesDep = rawAsyncDep(
    () async {
      var instance = await SharedPreferences.getInstance();
      return instance;
    },
    init: (prefs) async {
      sharedPreferences = await prefs;
      await prefs;
    },
    dispose: (prefs) async {}, // SharedPreferences does not require explicit disposal
  );

  late final dotEnvDep = rawAsyncDep(
    () => DotEnv(),
    init: (dotEnv) async {
      return await dotEnv.load();

      // return dotEnv;
    },
    dispose: (dotEnv) async {}, // DotEnv ما بيحتاجش dispose
  );

  late final dioDep = dep(() => Dio());
  late final appInterceptorDep = dep(() => AppInterceptor());
  late final logInterceptorDep = dep(() => LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        error: true,
        responseBody: false,
        responseHeader: false,
      ));

  // Core Utils
  late final apiConsumerDep = dep(() => DioConsumer(dio: dioDep.get));

  // DataSources
  late final homeRemoteDataSourceDep = dep(() => HomeRemoteDataSource(apiConsumerDep.get));

  late final homeLocalDataSourceDep = dep(() => HomeLocalDataSource(sharedPreferences));
  late final searchRemoteDataSourceDep = dep(() => SearchRemoteDataSource(apiConsumerDep.get));

  // Repositories
  late final homeRepositoryDep = dep(() => HomeRepository(
        homeRemoteDataSourceDep.get,
        homeLocalDataSourceDep.get,
      ));
  late final searchRepositoryDep = dep(() => SearchRepository(searchRemoteDataSourceDep.get));

  // Blocs
  late final homeCubitDep = dep(() => HomeCubit(homeRepositoryDep.get));

  // SearchCubit و OnBardingService كانوا factory في GetIt، فهنعرّفهم كـ dep بيدي instance جديدة كل مرة
  late final searchCubitDep = dep(() => SearchCubit(searchRepositoryDep.get));
  late final onBardingServiceDep = dep(() => OnBardingService(sharedPreferences));

  @override
  List<Set<AsyncDep>> get initializeQueue => [
        {sharedPreferencesDep, dotEnvDep}, // تحميلهم مع بعض لأنهم مستقلين
      ];
}

class AppScopeHolder extends ScopeHolder<AppScopeContainer> {
  @override
  AppScopeContainer createContainer() => AppScopeContainer();
}
