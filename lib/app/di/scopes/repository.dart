import 'package:climax/app/di/app_scope.dart';
import 'package:climax/features/home/data/repositories/home_repository.dart';
import 'package:climax/features/search/data/repositories/search_repository.dart';
import 'package:yx_scope/yx_scope.dart';

class RepositoriesModule extends ScopeModule<AppScopeContainer> {
  RepositoriesModule(super.container);

  late final homeRepositoryDep = dep(() => HomeRepository(
        container.dataSourcesModule.homeRemoteDataSourceDep.get,
        container.dataSourcesModule.homeLocalDataSourceDep.get,
      ));
  late final searchRepositoryDep =
      dep(() => SearchRepository(container.dataSourcesModule.searchRemoteDataSourceDep.get));
}
