import 'package:climax/app/di/scopes/app_scope.dart';
import 'package:climax/app/di/scopes/data_source.dart';
import 'package:climax/app/di/scopes/network.dart';
import 'package:climax/app/di/scopes/repository.dart';
import 'package:climax/features/home/logic/home/home_cubit.dart';
import 'package:climax/features/onboarding/logic/on_barding_service.dart';
import 'package:climax/features/search/logic/search_cubit.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yx_scope/yx_scope.dart';

class AppScopeContainer extends ScopeContainer implements AppScope {
  // External dependencies
  late SharedPreferences sharedPreferences;
  late DotEnv dotEnv;

  // Asynchronous dependencies
  late final sharedPreferencesDep = rawAsyncDep(
    () async => await SharedPreferences.getInstance(),
    init: (prefs) async {
      sharedPreferences = await prefs;
      await prefs;
    },
    dispose: (prefs) async {}, // SharedPreferences لا يحتاج إلى dispose
  );

  late final dotEnvDep = rawAsyncDep(
    () => DotEnv(),
    init: (dotEnv) async {
      this.dotEnv = dotEnv;
      await this.dotEnv.load();
    },
    dispose: (dotEnv) async {}, // DotEnv لا يحتاج إلى dispose
  );

  // Modules
  late final networkModule = NetworkModule(this);
  late final dataSourcesModule = DataSourcesModule(this);
  late final repositoriesModule = RepositoriesModule(this);

  // Blocs
  late final _homeCubitDep = dep(() => HomeCubit(repositoriesModule.homeRepositoryDep.get));
  late final _searchCubitDep = dep(() => SearchCubit(repositoriesModule.searchRepositoryDep.get));
  late final _onBardingServiceDep = dep(() => OnBardingService(sharedPreferences));

  @override
  List<Set<AsyncDep>> get initializeQueue => [
        {sharedPreferencesDep, dotEnvDep}, // تحميلهم مع بعض لأنهم مستقلين
      ];

  // Implement AppScope interface
  @override
  HomeCubit get homeCubit => _homeCubitDep.get;

  @override
  SearchCubit get searchCubit => _searchCubitDep.get;

  @override
  OnBardingService get onBardingService => _onBardingServiceDep.get;
}
