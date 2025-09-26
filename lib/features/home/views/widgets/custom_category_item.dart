import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/models/category_model.dart';
import 'package:mini_nft_marketplace_app/core/resourses/color_manager.dart';
import 'package:mini_nft_marketplace_app/core/resourses/font_managers.dart';
import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';

class CustomCategoryItem extends StatelessWidget {
  const CustomCategoryItem({
    super.key,
    required this.categoryModel,
    // required this.title,
    // required this.image,
  });
  // final String title;
  // final String image;
  final CategoryModel categoryModel;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(RadiusValues.r27_03),
          child: Image(
            image: AssetImage(categoryModel.image),
            height: HeightValues.h167_57,
            width: WidthValues.w252_26,
          ),
        ),
        Positioned(
          bottom: PositionedValues.po,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(RadiusValues.r27_03),
              bottomRight: Radius.circular(RadiusValues.r27_03),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: BlurValues.b3,
                sigmaY: BlurValues.b3,
              ),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      ColorManager.kColorBlack.withValues(alpha: 0),
                      ColorManager.kColorBlack.withValues(alpha: .45),
                    ],
                  ),
                ),
                height: HeightValues.h45_06,
                width: WidthValues.w252_26,
                child: Text(
                  categoryModel.title,
                  style: const TextStyle(
                    fontSize: FontSize.f19_82,
                    fontFamily: FontMangers.sfRroDisplay,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
