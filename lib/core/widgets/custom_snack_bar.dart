// import 'package:flutter/material.dart';
// import 'package:tech_nest_admin/core/theme/app_colors.dart';

// class CustomSnackBar extends StatelessWidget {
//   final String message;

//   const CustomSnackBar({super.key, required this.message});

//   @override
//   Widget build(BuildContext context) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message, textAlign: TextAlign.center),
//         dismissDirection: DismissDirection.horizontal,
//         backgroundColor: AppColors.eye,
//         padding: EdgeInsets.all(15),
//         behavior: SnackBarBehavior.floating,
//         margin: EdgeInsets.only(bottom: 20, left: 30, right: 30),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         duration: Duration(seconds: 3),
//       ),
//       snackBarAnimationStyle: AnimationStyle(
//         duration: Duration(seconds: 1),
//         reverseDuration: Duration(seconds: 1),
//       ),
//     );
//     return SizedBox.shrink();
//   }
// }

import 'package:flutter/material.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';

ScaffoldFeatureController customSnackBar(
  BuildContext context, {
  required String message,
}) {
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, textAlign: TextAlign.center),
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: AppColors.eye,
      padding: EdgeInsets.all(15),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(bottom: 20, left: 30, right: 30),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      duration: Duration(seconds: 3),
    ),
    snackBarAnimationStyle: AnimationStyle(
      duration: Duration(seconds: 1),
      reverseDuration: Duration(seconds: 1),
    ),
  );
}
