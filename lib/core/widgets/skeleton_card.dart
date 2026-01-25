import 'package:flutter/material.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';

class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.enabledBorder,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 20,
              width: MediaQuery.of(context).size.width * 0.3,
              color: AppColors.hintText,
            ),
          ],
        ),
      ),
    );
  }
}
