import 'package:climax/core/api/api_consumer.dart';
import 'package:climax/core/api/dio_consumer.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'injection.config.dart';

final getIt = GetIt.instance;

final serviceLocator = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => serviceLocator.init();

@module
abstract class AppModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @preResolve
  Future<DotEnv> get dotEnv async {
    final dotEnv = DotEnv();
    await dotEnv.load();
    return dotEnv;
  }

  @lazySingleton
  ApiConsumer get apiConsumer => DioConsumer(dio: dio);

  @lazySingleton
  LogInterceptor get logInterceptor => LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        error: true,
        responseBody: false,
        responseHeader: false,
      );

  @lazySingleton
  Dio get dio => Dio();
}
