import 'package:flutter/cupertino.dart';
import 'package:mini_nft_marketplace_app/core/resourses/constants.dart';
import 'package:mini_nft_marketplace_app/core/resourses/strings_managers.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/category_section.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/collection_section.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_card__collection.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_card_top_seller.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_category_item.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_sub_title.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/seller_section.dart';

import '../../../core/resourses/size_manager.dart';

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView(
        children: [
          CategorySection(),
          const SizedBox(height: HeightValues.h27),
          const CustomSubTitle(
            title: StringsManager.trendingCollectionHomePage,
          ),
          const SizedBox(height: 10),
          CollectionSection(),
          const SizedBox(height: HeightValues.h27),
          const CustomSubTitle(title: StringsManager.topSeller),
          const SizedBox(height: 7),
          SellerSection(),
          const SizedBox(height: HeightValues.h27),
          const CustomSubTitle(title: StringsManager.topSeller),
          const SizedBox(height: 7),
          SellerSection(),
          const SizedBox(height: HeightValues.h27),
        ],
      ),
    );
  }
}
