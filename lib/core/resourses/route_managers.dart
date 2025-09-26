import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/features/home/views/root_view.dart';
import 'package:mini_nft_marketplace_app/features/onBoarding/views/on_boarding_page.dart';
import 'package:mini_nft_marketplace_app/features/state/screens/state_page.dart';

class RouteManagers {
  static Map<String, WidgetBuilder> routes = {
    RouteName.kOnBoardingPage: (context) => const OnBoardingPage(),
    RouteName.kRootView: (context) => const RootView(),
    RouteName.kStatePage: (context) => const StatePage(),
  };
}

class RouteName {
  static const String kOnBoardingPage = "on_boarding_page";
  static const String kRootView = "root_view";
  static const String kStatePage = "state_page";
}
