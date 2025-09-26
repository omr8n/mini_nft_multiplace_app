// // import 'package:flutter/material.dart';
// // import 'package:mini_nft_marketplace_app/core/resourses/color_manager.dart';
// // import 'package:mini_nft_marketplace_app/core/resourses/font_managers.dart';
// // import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';
// // import 'package:mini_nft_marketplace_app/core/resourses/strings_managers.dart';

// // class ActiveSubTitleStatsPage extends StatelessWidget {
// //   const ActiveSubTitleStatsPage({
// //     super.key,
// //     required this.active,
// //     required this.title,
// //     required this.iconData,
// //   });
// //   final bool active;
// //   final String title;
// //   final IconData iconData;
// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Row(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Icon(iconData, color: ColorManager.kColorGrey),
// //             Text(
// //               StringsManager.ranking,
// //               style: TextStyle(
// //                 color: active
// //                     ? const Color.fromRGBO(255, 255, 255, 1)
// //                     : ColorManager.kColorGrey,
// //                 fontFamily: FontMangers.sfRroDisplay,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 20),
// //         if (active)
// //           Container(
// //             decoration: BoxDecoration(
// //               color: ColorManager.kColorDarkBanafseg,
// //               boxShadow: [
// //                 BoxShadow(
// //                   offset: Offset(0, -5),
// //                   color: ColorManager.kColorDarkBanafseg,
// //                   blurRadius: 16,

// //                   spreadRadius: 1,
// //                 ),
// //               ],
// //             ),
// //             width: WidthValues.w106,
// //             height: 3.6,
// //           ),
// //       ],
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:mini_nft_marketplace_app/core/resourses/color_manager.dart';
// import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';

// class ActiveSubTitleStatsPage extends StatelessWidget {
//   final bool active;
//   final String title;
//   final IconData iconData;

//   const ActiveSubTitleStatsPage({
//     super.key,
//     required this.active,
//     required this.title,
//     required this.iconData,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         AnimatedContainer(
//           duration: const Duration(milliseconds: 150),
//           curve: Curves.easeInOut,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(),
//           child: Row(
//             children: [
//               Icon(
//                 iconData,
//                 color: active ? ColorManager.kColorLightBlue : Colors.grey,
//                 size: active ? 26 : 22,
//               ),
//               const SizedBox(width: 6),
//               AnimatedDefaultTextStyle(
//                 duration: const Duration(milliseconds: 150),
//                 curve: Curves.easeInOut,
//                 style: TextStyle(
//                   fontSize: active ? 18 : 16,
//                   fontWeight: active ? FontWeight.bold : FontWeight.normal,
//                   color: active ? ColorManager.kColorLightBlue : Colors.grey,
//                 ),
//                 child: Text(title),
//               ),
//             ],
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//             color: ColorManager.kColorDarkBanafseg,
//             boxShadow: [
//               BoxShadow(
//                 offset: Offset(0, -5),
//                 color: ColorManager.kColorDarkBanafseg,
//                 blurRadius: 16,

//                 spreadRadius: 1,
//               ),
//             ],
//           ),
//           width: WidthValues.w106,
//           height: 3.6,
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:mini_nft_marketplace_app/core/resourses/color_manager.dart';
import 'package:mini_nft_marketplace_app/core/resourses/size_manager.dart';

class ActiveSubTitleStatsPage extends StatelessWidget {
  final bool active;
  final String title;
  final IconData iconData;

  const ActiveSubTitleStatsPage({
    super.key,
    required this.active,
    required this.title,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              AnimatedScale(
                scale: active ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeOutBack,
                child: Icon(
                  iconData,
                  color: active ? ColorManager.kColorLightBlue : Colors.grey,
                  size: active ? 26 : 22,
                ),
              ),
              const SizedBox(width: 6),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
                style: TextStyle(
                  fontSize: active ? 18 : 16,
                  fontWeight: active ? FontWeight.bold : FontWeight.normal,
                  color: active ? ColorManager.kColorLightBlue : Colors.grey,
                ),
                child: Text(title),
              ),
            ],
          ),
        ),

        // الخط المتحرك تحت العنصر
        AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeInOut,
          width: active ? WidthValues.w106 : 0,
          height: 3.6,
          decoration: BoxDecoration(
            color: active
                ? ColorManager.kColorDarkBanafseg
                : Colors.transparent,
            boxShadow: active
                ? [
                    BoxShadow(
                      offset: const Offset(0, -3),
                      color: ColorManager.kColorDarkBanafseg.withValues(
                        alpha: 0.7,
                      ),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
        ),
      ],
    );
  }
}
