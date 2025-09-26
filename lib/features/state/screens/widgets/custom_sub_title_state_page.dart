import 'package:flutter/material.dart';

import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';
import 'package:mini_nft_marketplace_app/core/resourses/strings_managers.dart';
import 'package:mini_nft_marketplace_app/features/state/screens/widgets/active_sub_title_stats_page.dart';

class CustomSubTitleStatePage extends StatefulWidget {
  const CustomSubTitleStatePage({super.key});

  @override
  State<CustomSubTitleStatePage> createState() =>
      _CustomSubTitleStatePageState();
}

class _CustomSubTitleStatePageState extends State<CustomSubTitleStatePage> {
  int _selectedIndex = 0; // 0 = ranking , 1 = activity

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = 0;
                });
              },
              child: ActiveSubTitleStatsPage(
                active: _selectedIndex == 0,
                title: StringsManager.ranking,
                iconData: Icons.stacked_bar_chart,
              ),
            ),
            SizedBox(width: WidthValues.w28_83),
            GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = 1;
                });
              },
              child: ActiveSubTitleStatsPage(
                active: _selectedIndex == 1,
                title: StringsManager.activity,
                iconData: Icons.stacked_line_chart,
              ),
            ),
          ],
        ),
        SizedBox(height: HeightValues.h6),

        // الخط المتحرك
      ],
    );
  }
}
