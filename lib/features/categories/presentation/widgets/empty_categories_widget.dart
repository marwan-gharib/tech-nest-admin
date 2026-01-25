import 'package:flutter/material.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/theme/app_text_styles.dart';

class EmptyCategoriesWidget extends StatelessWidget {
  const EmptyCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.category_outlined,
            size: 96,
            color: AppColors.enabledBorder,
          ),
          const SizedBox(height: 16),
          Text(
            'No categories yet',
            style: AppTextStyles.lable.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            'Start by adding your first category',
            style: AppTextStyles.hintStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
