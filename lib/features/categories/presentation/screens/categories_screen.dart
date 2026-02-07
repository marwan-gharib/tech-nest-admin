import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/cubits/fetch_categories_cubit/fetch_categories_cubit.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/core/widgets/custom_grid_widget.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/core/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/core/widgets/item_card.dart';
import 'package:tech_nest_admin/core/widgets/loading_dialoge.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/core/enums/enums.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/categories_dialoge.dart';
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
                itemBuilder: (category) => ItemCard(
                  name: category.name,
                  imgUrl: category.imgUrl,
                  onEdit: () => _onEditPressed(context, category: category),
                  onDelete: () => _onDeletePressed(context, category: category),
                  onTap: () => context.push(
                    "${RouterConsts.productsScreenPath}?categoryId=${category.id}",
                  ),
                ),
              );
            }
            return Center(
              child: RepaintBoundary(
                child: SpinKitFadingCircle(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _onAddPressed(context),
          label: Icon(Icons.add),
        ),
      ),
    );
  }

  void _onAddPressed(BuildContext context) async {
    final cubit = context.read<CategoriesCubit>();

    final String? name = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      builder: (context) => BlocProvider<CategoriesCubit>.value(
        value: cubit,
        child: CategoriesDialoge(DialogeType.add),
      ),
    );

    if (name != null) {
      await cubit.addCategory(categoryName: name);
    }
  }

  void _onEditPressed(
    BuildContext context, {
    required CategoriesEntity category,
  }) async {
    final cubit = context.read<CategoriesCubit>();

    final String? name = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      builder: (context) => BlocProvider<CategoriesCubit>.value(
        value: cubit,
        child: CategoriesDialoge(
          DialogeType.update,
          initialName: category.name,
        ),
      ),
    );

    if (name != null) {
      await cubit.updateCategory(id: category.id, name: name);
    }
  }

  void _onDeletePressed(
    BuildContext context, {
    required CategoriesEntity category,
  }) async {
    bool shouldDelete = false;

    await AwesomeDialog(
      context: context,
      animType: AnimType.scale,
      autoDismiss: true,
      dismissOnBackKeyPress: true,
      dismissOnTouchOutside: true,
      dialogType: DialogType.question,
      body: Text('Delete "${category.name}" category?'),
      btnOkOnPress: () async {
        shouldDelete = true;
      },
      btnOkText: 'Ok',
    ).show();

    if (shouldDelete && context.mounted) {
      final cubit = context.read<CategoriesCubit>();

      await Future.delayed(Duration(milliseconds: 200));
      if (context.mounted) {
        showLoadingDialog(context);
        await Future.delayed(Duration(milliseconds: 600));
      }
      await cubit.deleteCategory(categoryId: category.id);

      if (context.mounted) {
        context.pop();
      }
    }
  }
}
