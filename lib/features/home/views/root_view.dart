import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/resourses/color_manager.dart';
import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';
import 'package:mini_nft_marketplace_app/core/resourses/strings_managers.dart';
import 'package:mini_nft_marketplace_app/features/home/views/home_view.dart';
import 'package:mini_nft_marketplace_app/features/home/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:mini_nft_marketplace_app/features/state/screens/state_page.dart';

class RootView extends StatefulWidget {
  const RootView({super.key});

  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {
  int index = 0;
  List<Widget> screens = [HomePage(), StatePage()];

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomBottomNavigationBar(
        onPressedHome: () {
          index = 0;
          setState(() {});
        },
        onPressedStats: () {
          index = 1;
          setState(() {});
        },
        widthScreen: widthScreen,
        currentIndex: index,
      ),
      body: screens[index],
      appBar: index == 0
          ? AppBar(
              centerTitle: true,
              title: Text(StringsManager.titleHomePage),
              backgroundColor: Colors.transparent,
            )
          : index == 1
          ? AppBar(
              actions: const [
                Padding(
                  padding: EdgeInsets.only(right: PaddingValues.p14),
                  child: Icon(Icons.more_horiz),
                ),
              ],
              centerTitle: true,
              title: const Text(StringsManager.stats),
              backgroundColor: Colors.transparent,
            )
          : AppBar(title: const Text("null")),
      backgroundColor: ColorManager.kColorPrimary,
    );
  }
}
