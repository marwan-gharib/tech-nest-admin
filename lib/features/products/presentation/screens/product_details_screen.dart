import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/constants/assets.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';
import 'package:tech_nest_admin/core/cubits/fetch_categories_cubit/fetch_categories_cubit.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductEntity product;
  final Future<bool> Function() onDelete;

  const ProductDetailsScreen({
    required this.product,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            _sliverAppBar(context),
            SliverList(
              delegate: SliverChildListDelegate([
                Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ..._productInfo(context),
                      const SizedBox(height: 40),
                      Center(
                        child: ElevatedButton(
                          onPressed: () async {
                            final shouldDelete = await onDelete();
                            if (context.mounted && shouldDelete) {
                              Navigator.of(context, rootNavigator: true).pop();
                            }
                          },
                          style: Theme.of(context).elevatedButtonTheme.style!
                              .copyWith(
                                backgroundColor: WidgetStateProperty.all(
                                  Theme.of(context).colorScheme.error,
                                ),
                              ),
                          child: const Text("Delete"),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.3,
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  SliverAppBar _sliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.height * 0.7,
      pinned: true,
      stretch: true,
      iconTheme: IconThemeData(
        color: Theme.of(context).colorScheme.onSecondary,
      ),
      flexibleSpace: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(20.0),
        ),
        child: FlexibleSpaceBar(
          background: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: product.id,
                child: CachedNetworkImage(
                  memCacheHeight: 300,
                  memCacheWidth: 300,
                  imageUrl: "${Endpoints.baseUrl}${product.imgUrl}",
                  placeholder: (context, url) => Center(
                    child: SpinKitWaveSpinner(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    Assets.brokenImage,
                    color: Theme.of(context).shadowColor,
                  ),
                  fit: BoxFit.fill,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentGeometry.topStart,
                    end: AlignmentGeometry.bottomCenter,
                    colors: [
                      Theme.of(context).shadowColor,
                      AppColors.transparent,
                      AppColors.transparent,
                      AppColors.transparent,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Column _descriptionInfo(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicWidth(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$label :", style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 4),
              Container(height: 3, color: Theme.of(context).primaryColor),
            ],
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            const SizedBox(width: 20),
            Expanded(
              child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  List<Widget> _productInfo(BuildContext context) {
    return [
      Text(product.name, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 6),
      Text(
        "Price: \$${product.price}",
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      const SizedBox(height: 6),
      Text(
        "Stock: ${product.stock}",
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      const SizedBox(height: 6),
      BlocConsumer<FetchCategoriesCubit, CategoriesState>(
        listener: (context, state) {
          if (state is CategoriesFailed) {
            customSnackBar(context, message: state.message);
          }
        },
        builder: (context, state) {
          if (state is CategoriesLoaded) {
            final String categoryName = state.categories
                .firstWhere((category) => category.id == product.categoryId)
                .name;
            return Text(
              "Category: $categoryName",
              style: Theme.of(context).textTheme.bodyLarge,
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
      const SizedBox(height: 16),
      _descriptionInfo(
        context,
        label: "Description",
        value: product.description,
      ),
    ];
  }
}
