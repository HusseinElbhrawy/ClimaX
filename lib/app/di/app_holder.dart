import 'package:climax/app/di/app_listener.dart';
import 'package:climax/app/di/app_scope.dart';
import 'package:yx_scope/yx_scope.dart';

class AppScopeHolder extends ScopeHolder<AppScopeContainer> {
  static const _listener = AppListener();

  AppScopeHolder() : super(scopeListeners: [_listener], depListeners: [_listener]);

  @override
  AppScopeContainer createContainer() => AppScopeContainer();
}
