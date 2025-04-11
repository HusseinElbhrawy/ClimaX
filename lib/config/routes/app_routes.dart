import 'package:climax/core/utils/app_strings.dart';
import 'package:climax/features/home/presentation/screens/home/home_screen.dart';
import 'package:climax/features/home/presentation/screens/weather_details/weather_details_screen.dart';
import 'package:climax/features/onboarding/presentation/screens/on_boarding_screen.dart';
import 'package:climax/features/search/logic/search_cubit.dart';
import 'package:climax/features/search/presentation/screens/search/search_screen.dart';
import 'package:climax/features/splash/presentation/screens/splash_screen.dart';
import 'package:climax/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Routes {
  static const String splashRoute = '/splash';
  static const String onboardingRoute = '/onboarding';
  static const String homeRoute = '/home';
  static const String weatherDetailsRoute = '/weather-details';
  static const String searchRoute = '/search';
  static const String searchResultDetailsRoute = '/search-results-details';
}

class AppRoutes {
  static Route? onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.splashRoute:
        return CupertinoPageRoute(
          builder: (_) => const SplashScreen(),
          settings: routeSettings,
        );
      case Routes.onboardingRoute:
        return CupertinoPageRoute(
          builder: (_) => const OnBoardingScreen(),
          settings: routeSettings,
        );
      case Routes.homeRoute:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            // create: (context) =>
            //     serviceLocator<HomeCubit>()..fetchWeatherData(),
            create: (context) {
              // return HomeCubit(appHolder.scope!.homeRepositoryDep.get);
              return appHolder.scope!.homeCubitDep.get..fetchWeatherData();
            },
            child: const HomeScreen(),
          ),
          settings: routeSettings,
        );
      case Routes.weatherDetailsRoute:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider.value(
            // value: serviceLocator<HomeCubit>(),
            // value: HomeCubit(appHolder.scope!.homeRepositoryDep.get),
            value: appHolder.scope!.homeCubitDep.get,
            child: const WeatherDetailsScreen(),
          ),
          settings: routeSettings,
        );
      case Routes.searchRoute:
        return CupertinoPageRoute(
          builder: (context) {
            return MultiBlocProvider(
              providers: [
                BlocProvider.value(
                  // value: serviceLocator<HomeCubit>(),
                  value: appHolder.scope!.homeCubitDep.get,
                ),
                BlocProvider(
                  // create: (context) => serviceLocator<SearchCubit>(),
                  create: (context) => SearchCubit(appHolder.scope!.searchRepositoryDep.get),
                  // create: (context) => appHolder.scope!.searchCubitDep.get,
                )
              ],
              child: const SearchScreen(),
            );
          },
          settings: routeSettings,
        );
      // case Routes.searchResultDetailsRoute:
      //   return CupertinoPageRoute(
      //     builder: (_) => BlocProvider.value(
      //       value: serviceLocator<HomeCubit>(),
      //       child: const SearchResultDetailsScreen(),
      //     ),
      //     settings: routeSettings,
      //   );
      //! Default
      default:
        return _unDefinedRoute();
    }
  }

  static MaterialPageRoute<dynamic> _unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text(
            AppStrings.noRouteFound,
          ),
        ),
        body: const Center(
          child: Text(
            AppStrings.noRouteFound,
          ),
        ),
      ),
    );
  }
}
