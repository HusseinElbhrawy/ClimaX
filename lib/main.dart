import 'package:climax/app/di/app_holder.dart';
import 'package:climax/config/theme/theme_provider.dart';
import 'package:flutter/material.dart';

import 'app/app.dart';

var appHolder = AppScopeHolder();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await initDI();

  await appHolder.create();
  await ThemeManager.loadTheme();

  runApp(MyApp());
}
