import 'package:climax/features/home/logic/home/home_cubit.dart';
import 'package:climax/features/onboarding/logic/on_barding_service.dart';
import 'package:climax/features/search/logic/search_cubit.dart';
import 'package:yx_scope/yx_scope.dart';

abstract class AppScope implements Scope {
  HomeCubit get homeCubit;
  SearchCubit get searchCubit;
  OnBardingService get onBardingService;
}
