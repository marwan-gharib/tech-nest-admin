import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/custom_dialoge.dart';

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
            if (state is CategoriesLoading || state is CategoriesFailed) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            } else if (state is CategoriesLoaded) {
              return BlocSelector<
                CategoriesCubit,
                CategoriesState,
                List<CategoriesEntity>
              >(
                selector: (state) {
                  if (state is CategoriesLoaded) {
                    return state.categories;
                  }
                  return [];
                },
                builder: (context, categories) {
                  return ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (context, i) {
                      final category = categories[i];
                      return Card(
                        key: ValueKey(category.id),
                        child: Text(category.name),
                      );
                    },
                  );
                },
              );
            } else {
              return Container(color: Colors.grey, margin: EdgeInsets.all(30));
            }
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
      cubit.addCategory(
        params: CategoryParams(name: name, img: cubit.categoryPicture),
      );
    }
  }
}
