import 'package:climax/app/di/app_scope.dart';
import 'package:climax/features/home/data/datasources/home_local_data_source.dart';
import 'package:climax/features/home/data/datasources/home_remote_data_source.dart';
import 'package:climax/features/search/data/datasources/search_remote_data_source.dart';
import 'package:yx_scope/yx_scope.dart';

class DataSourcesModule extends ScopeModule<AppScopeContainer> {
  DataSourcesModule(super.container);

  late final homeRemoteDataSourceDep = dep(() => HomeRemoteDataSource(container.networkModule.apiConsumerDep.get));
  late final homeLocalDataSourceDep = dep(() => HomeLocalDataSource(container.sharedPreferences));
  late final searchRemoteDataSourceDep = dep(() => SearchRemoteDataSource(container.networkModule.apiConsumerDep.get));
}
