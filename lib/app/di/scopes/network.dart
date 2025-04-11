import 'package:climax/app/di/app_scope.dart';
import 'package:climax/core/api/app_interceptor.dart';
import 'package:climax/core/api/dio_consumer.dart';
import 'package:dio/dio.dart';
import 'package:yx_scope/yx_scope.dart';

class NetworkModule extends ScopeModule<AppScopeContainer> {
  NetworkModule(super.container);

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

  late final apiConsumerDep = dep(() => DioConsumer(dio: dioDep.get));
}
