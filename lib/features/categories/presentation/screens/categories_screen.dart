import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/widgets/custom_grid_widget.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/enums/dialoge_enum.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/category_card.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/custom_dialoge.dart';
import 'package:tech_nest_admin/core/widgets/empty_screen_widget.dart';
import 'package:tech_nest_admin/core/widgets/skeleton_card.dart';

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
                return EmptyScreenWidget(
                  icon: Icons.category,
                  label: "category",
                );
              }

              final isLoading = state is CategoriesLoading;
              final List<CategoriesEntity> categories = !isLoading
                  ? (state as CategoriesLoaded).categories
                  : [];

              return CustomGridWidget<CategoriesEntity>(
                isLoading: isLoading,
                items: categories,
                skeltonWidget: SkeletonCard(),
                itemBuilder: (category) => CategoryCard(category: category),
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
