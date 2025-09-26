import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/resourses/constants.dart';
import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_card__collection.dart';

class CollectionSection extends StatelessWidget {
  const CollectionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HeightValues.h194,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => CustomCardCollection(
          collctionsModel: Constants.collectionList[index],
        ),
        separatorBuilder: (context, index) =>
            const SizedBox(width: WidthValues.w28_83),
        itemCount: Constants.collectionList.length,
      ),
    );
  }
}
