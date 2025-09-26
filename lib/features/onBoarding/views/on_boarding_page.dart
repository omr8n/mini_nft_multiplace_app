import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/features/onBoarding/views/widgets/custom_background_image_on_boarding_page.dart';
import 'package:mini_nft_marketplace_app/features/onBoarding/views/widgets/custom_componenet_on_boarding_page.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CustomBackgroundImageOnBoardingPage(),
            CustomComponentOnBoardingPage(),
          ],
        ),
      ),
    );
  }
}
