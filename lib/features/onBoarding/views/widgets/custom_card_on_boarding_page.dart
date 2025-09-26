import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/resourses/color_manager.dart';
import 'package:mini_nft_marketplace_app/core/resourses/font_managers.dart';
import 'package:mini_nft_marketplace_app/core/resourses/route_managers.dart';
import 'package:mini_nft_marketplace_app/core/resourses/strings_managers.dart';

import '../../../../core/resourses/size_manager.dart';

class CustomCardOnBoardingPage extends StatelessWidget {
  const CustomCardOnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: BlurValues.b10,
          sigmaY: BlurValues.b10,
        ),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(PaddingValues.p25),
          height: HeightValues.h191,
          width: WidthValues.w306,
          color: ColorManager.kColorWhite.withValues(alpha: 0.1),
          child: Column(
            children: [
              const Text(
                StringsManager.titleCardOnBoardingPage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorManager.kColorWhite,
                  fontSize: FontSize.f19_82,
                  fontFamily: FontMangers.sfRroDisplay,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: HeightValues.h6),
              const Text(
                StringsManager.descCardOnBoardingPage,
                textAlign: TextAlign.center,
                style: TextStyle(color: ColorManager.kColorLightWhite),
              ),
              const SizedBox(height: HeightValues.h10),
              Container(
                width: WidthValues.w198_2,
                decoration: BoxDecoration(
                  // color: Color(0xff97A9F6),
                  gradient: const LinearGradient(
                    colors: [Color(0xff97A9F6), ColorManager.kColorLightWhite],
                  ),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(RadiusValues.r40),
                  ),
                  border: Border.all(color: ColorManager.kColorWhite),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(RadiusValues.r40),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: BlurValues.b100,
                      sigmaY: 30,
                    ),
                    child: MaterialButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteName.kRootView,
                        );
                      },
                      child: const Text(
                        StringsManager.btnTitleCardOnBoardingPage,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
