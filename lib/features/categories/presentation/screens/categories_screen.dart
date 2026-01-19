import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/category_card.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/custom_dialoge.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/skeleton_card.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<CategoriesCubit, CategoriesState>(
          listener: (context, state) {
            if (state is CategoriesFailed) {
              customSnackBar(context, message: state.message);
            }
          },
          builder: (context, state) {
            if (state is CategoriesLoading || state is CategoriesLoaded) {
              final isLoading = state is CategoriesLoading;
              final categories = !isLoading
                  ? (state as CategoriesLoaded).categories
                  : [];

              return GridView.builder(
                physics: BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: isLoading ? 12 : categories.length,
                itemBuilder: (context, i) {
                  final category = !isLoading ? categories[i] : null;

                  return Skeletonizer(
                    enabled: isLoading,
                    child: isLoading
                        ? SkeletonCard()
                        : CategoryCard(category: category),
                  );
                },
              );
            }
            return Center(
              child: CircularProgressIndicator(color: AppColors.primary),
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

  void _onFabPressed(BuildContext context) async {
    final cubit = context.read<CategoriesCubit>();

    final String? name = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      builder: (context) => BlocProvider<CategoriesCubit>.value(
        value: cubit,
        child: const CustomDialoge(),
      ),
    );

    if (name != null) {
      cubit.addCategory(categoryName: name);
    }
  }
}
