import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/enums/dialoge_enum.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/custom_dialoge.dart';

class CategoryCard extends StatelessWidget {
  final CategoriesEntity category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Card(
            color: AppColors.cardBackground,
            key: ValueKey(category.id),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _imgWidget(context),
                  SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.only(left: 12, right: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(category.name),
                        InkWell(
                          child: Icon(
                            Icons.delete,
                            size: 24,
                            color: AppColors.special,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 10,
          child: InkWell(
            onTap: () => _onEditPressed(context),
            child: CircleAvatar(
              radius: 16,
              child: Icon(Icons.edit_outlined, size: 18, color: AppColors.eye),
            ),
          ),
        ),
      ],
    );
  }

  SizedBox _imgWidget(BuildContext context) {
    return SizedBox(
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
                      child: SpinKitWaveSpinner(color: AppColors.primary),
                    ),
                  );
          },
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  void _onEditPressed(BuildContext context) async {
    final cubit = context.read<CategoriesCubit>();

    final String? name = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      builder: (context) => BlocProvider<CategoriesCubit>.value(
        value: cubit,
        child: CustomDialoge(
          DialogeType.update,

          controller: TextEditingController(text: category.name),
        ),
      ),
    );

    if (name != null) {
      await cubit.updateCategory(
        params: CategoryParams(id: category.id, name: name),
      );
    }
  }
}
