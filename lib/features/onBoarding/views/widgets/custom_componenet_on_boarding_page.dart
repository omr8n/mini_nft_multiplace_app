import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';
import 'package:mini_nft_marketplace_app/features/onBoarding/views/widgets/custom_card_on_boarding_page.dart';
import 'package:mini_nft_marketplace_app/features/onBoarding/views/widgets/custom_title_on_borading_page.dart';

class CustomComponentOnBoardingPage extends StatelessWidget {
  const CustomComponentOnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: HeightValues.h70),
          CustomTitleOnBoardingPage(),
          Spacer(),
          CustomCardOnBoardingPage(),
          SizedBox(height: HeightValues.h70),
        ],
      ),
    );
  }
}
