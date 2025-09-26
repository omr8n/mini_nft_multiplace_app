import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/resourses/constants.dart';
import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_category_item.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HeightValues.h167_57,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) =>
            CustomCategoryItem(categoryModel: Constants.categoryList[index]),
        separatorBuilder: (context, index) =>
            const SizedBox(width: WidthValues.w9),
        itemCount: 3,
      ),
    );
  }
}
