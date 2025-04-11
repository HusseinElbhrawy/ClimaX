import 'package:climax/main.dart';
import 'package:flutter/material.dart';

class OnBoardingSkipButtonWidget extends StatefulWidget {
  const OnBoardingSkipButtonWidget({
    super.key,
  });

  @override
  State<OnBoardingSkipButtonWidget> createState() => _OnBoardingSkipButtonWidgetState();
}

class _OnBoardingSkipButtonWidgetState extends State<OnBoardingSkipButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      // onPressed: () async => await serviceLocator<OnBardingService>().navigateToHome(context),
      onPressed: () async => await appHolder.scope!.onBardingServiceDep.get.navigateToHome(context),
      child: const Text('Skip'),
    );
  }
}
