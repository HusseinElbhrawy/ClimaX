import 'package:climax/app/di/app_holder.dart';
import 'package:climax/config/theme/theme_provider.dart';
import 'package:flutter/material.dart';

import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await initDI();
  var appHolder = AppScopeHolder();

  await appHolder.create();
  await ThemeManager.loadTheme();

  runApp(MyApp());
}
