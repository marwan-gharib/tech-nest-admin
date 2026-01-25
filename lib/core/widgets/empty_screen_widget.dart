import 'package:flutter/material.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/theme/app_text_styles.dart';

class EmptyScreenWidget extends StatelessWidget {
  final IconData icon;
  final String label;

  const EmptyScreenWidget({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 96, color: AppColors.enabledBorder),
          const SizedBox(height: 16),
          Text(
            'No $label yet',
            style: AppTextStyles.lable.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            'Start by adding your first $label',
            style: AppTextStyles.hintStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
