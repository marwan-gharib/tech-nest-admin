import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';

class CategoryCard extends StatelessWidget {
  final CategoriesEntity category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBackground,
      key: ValueKey(category.id),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            SizedBox(
              height: 120,
              width: MediaQuery.of(context).size.width * 0.5,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(15),
                child: Image.network(
                  "${Endpoints.baseUrl}${category.imgUrl}",
                  loadingBuilder: (context, child, loadingProgress) {
                    return loadingProgress == null
                        ? child
                        : Center(
                            child: RepaintBoundary(
                              child: SpinKitWaveSpinner(
                                color: AppColors.primary,
                              ),
                            ),
                          );
                  },
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(category.name),
          ],
        ),
      ),
    );
  }
}
