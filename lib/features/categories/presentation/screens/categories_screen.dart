import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/enums/dialoge_enum.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/category_card.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/custom_dialoge.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/skeleton_card.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("Categories")),
        body: BlocConsumer<CategoriesCubit, CategoriesState>(
          listener: (context, state) {
            final String message = state is CategoriesFailed
                ? state.message
                : "Deleting Successfully";

            if (state is CategoriesDeletingSuccess ||
                state is CategoriesFailed) {
              customSnackBar(context, message: message);
            }
          },
          builder: (context, state) {
            if (state is CategoriesLoading || state is CategoriesLoaded) {
              if (state is CategoriesLoaded && state.categories.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.category_outlined,
                          size: 96,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'No categories yet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Start by adding your first category',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              }

              final isLoading = state is CategoriesLoading;
              final List<CategoriesEntity> categories = !isLoading
                  ? (state as CategoriesLoaded).categories
                  : [];

              return _categoriesGrid(
                isLoading: isLoading,
                categories: categories,
              );
            }
            return Center(
              child: RepaintBoundary(
                child: SpinKitFadingCircle(color: AppColors.primary),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _onFabPressed(context),
          label: Icon(Icons.add),
        ),
      ),
    );
  }

  GridView _categoriesGrid({
    required bool isLoading,
    required List<CategoriesEntity> categories,
  }) {
    return GridView.builder(
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      padding: EdgeInsets.only(top: 20, bottom: 80, left: 10, right: 10),
      itemCount: isLoading ? 12 : categories.length,
      itemBuilder: (context, i) {
        final category = !isLoading ? categories[i] : null;

        return Skeletonizer(
          enabled: isLoading,
          child: isLoading ? SkeletonCard() : CategoryCard(category: category!),
        );
      },
    );
  }

  void _onFabPressed(BuildContext context) async {
    final cubit = context.read<CategoriesCubit>();

    final String? name = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      builder: (context) => BlocProvider<CategoriesCubit>.value(
        value: cubit,
        child: CustomDialoge(DialogeType.add),
      ),
    );

    if (name != null) {
      await cubit.addCategory(categoryName: name);
    }
  }
}
