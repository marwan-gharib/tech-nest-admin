import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/widgets/custom_grid_widget.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/core/widgets/empty_screen_widget.dart';
import 'package:tech_nest_admin/core/widgets/skeleton_card.dart';
import 'package:tech_nest_admin/features/products/presentation/cubit/products_cubit.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("Products")),
        body: BlocConsumer<ProductsCubit, ProductsState>(
          listener: (context, state) {
            final String message = state is ProductsFailed
                ? state.message
                : "Deleting Successfully.";

            if (state is ProductsFailed || state is DeletingProductSuccess) {
              customSnackBar(context, message: message);
            }
          },
          builder: (context, state) {
            if (state is ProductsLoaded || state is ProductsLoading) {
              if (state is ProductsLoaded && state.products.isEmpty) {
                return EmptyScreenWidget(
                  icon: Icons.production_quantity_limits,
                  label: "product",
                );
              }
              final bool isLoading = state is ProductsLoading;
              final products = state is ProductsLoaded ? state.products : [];

              return CustomGridWidget(
                isLoading: isLoading,
                items: products,
                skeltonWidget: SkeletonCard(),
                itemBuilder: (product) => Container(),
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

  void _onFabPressed(BuildContext context) async {}
}
