import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:tech_nest_admin/core/cubits/fetch_categories_cubit/fetch_categories_cubit.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/enums/enums.dart';
import 'package:tech_nest_admin/core/router/router_consts.dart';
import 'package:tech_nest_admin/core/widgets/custom_grid_widget.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/core/widgets/empty_screen_widget.dart';
import 'package:tech_nest_admin/core/widgets/item_card.dart';
import 'package:tech_nest_admin/core/widgets/loading_dialoge.dart';
import 'package:tech_nest_admin/features/products/domain/entities/product_entity.dart';
import 'package:tech_nest_admin/features/products/presentation/cubit/products_cubit.dart';
import 'package:tech_nest_admin/features/products/presentation/models/product_form.dart';
import 'package:tech_nest_admin/features/products/presentation/widgets/products_dialoge.dart';

class ProductsScreen extends StatefulWidget {
  final String? appBarTitle;

  const ProductsScreen({super.key, this.appBarTitle});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    _scrollController = ScrollController();

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text(widget.appBarTitle ?? "Products")),
        body: BlocConsumer<ProductsCubit, ProductsState>(
          listener: _listener,
          builder: _builder,
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: () => _onAddPressed(context),
          label: const Icon(Icons.add),
        ),
      ),
    );
  }

  void _listener(BuildContext context, ProductsState state) {
    final String message = state is ProductsFailed
        ? state.message
        : "Deleting Successfully.";

    if (state is ProductsFailed || state is DeletingProductSuccess) {
      customSnackBar(context, message: message);
    }
  }

  Widget _builder(BuildContext context, ProductsState state) {
    if (state is ProductsLoaded) {
      if (state.products.isEmpty) {
        return const EmptyScreenWidget(icon: Icons.store, label: "product");
      }
      final products = state.products;

      log("${products.map((e) => e.id).toList()}");

      return NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.pixels >=
              notification.metrics.maxScrollExtent - 100) {
            context.read<ProductsCubit>().fetchProduct(loadMore: true);
          }
          return true;
        },
        child: Column(
          children: [
            Expanded(
              child: CustomGridWidget(
                scrollController: _scrollController,
                items: products,
                itemBuilder: (product) => Hero(
                  tag: product.id,
                  child: Material(
                    borderRadius: BorderRadius.circular(12),
                    type: MaterialType.transparency,
                    child: ItemCard(
                      name: product.name,
                      imgUrl: product.imgUrl,
                      onEdit: () => _onEditPressed(context, product: product),
                      onDelete: () => _onDeletePressed(
                        context,
                        productId: product.id,
                        productName: product.name,
                      ),
                      onTap: () => context.push(
                        "${RouterConsts.productsScreenPath}/${RouterConsts.productDetailsScreenPath}",
                        extra: {
                          "cubit": context.read<ProductsCubit>(),
                          "product": product,
                          "onDelete": () async => await _onDeletePressed(
                            context,
                            productName: product.name,
                            productId: product.id,
                          ),
                        },
                      ),
                      price: product.price,
                    ),
                  ),
                ),
              ),
            ),
            if (state.isLoadingMore)
              const Center(child: CircularProgressIndicator()),
          ],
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
  }

  void _onAddPressed(BuildContext context) async {
    final productsCubit = context.read<ProductsCubit>();

    final product = await showDialog<ProductForm>(
      context: context,
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: productsCubit),
          BlocProvider(
            create: (context) => sl<FetchCategoriesCubit>()..fetchCategories(),
          ),
        ],
        child: const ProductsDialoge(DialogeType.add),
      ),
    );

    if (product != null) {
      await productsCubit.addProduct(
        name: product.name,
        description: product.description,
        price: product.price,
        stock: product.stock,
        categoryId: product.categoryId,
      );
    }
  }

  Future<void> _onEditPressed(
    BuildContext context, {
    required ProductEntity product,
  }) async {
    final productsCubit = context.read<ProductsCubit>();

    final productForm = await showDialog<ProductForm>(
      context: context,
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: productsCubit),
          BlocProvider(
            create: (context) => sl<FetchCategoriesCubit>()..fetchCategories(),
          ),
        ],
        child: ProductsDialoge(
          DialogeType.update,
          initialName: product.name,
          initialDescription: product.description,
          initialStock: product.stock,
          initialprice: product.price,
          initialCategoryId: product.categoryId,
        ),
      ),
    );

    if (productForm != null) {
      productsCubit.updateProduct(
        id: product.id,
        name: productForm.name,
        description: productForm.description,
        price: productForm.price,
        stock: productForm.stock,
        categoryId: productForm.categoryId,
      );
    }
  }

  Future<bool> _onDeletePressed(
    BuildContext context, {
    required String productName,
    required int productId,
  }) async {
    bool shouldDelete = false;

    await AwesomeDialog(
      context: context,
      animType: AnimType.scale,
      autoDismiss: true,
      dismissOnBackKeyPress: true,
      dismissOnTouchOutside: true,
      dialogType: DialogType.question,
      body: Text('Delete "$productName" product?'),
      btnOkOnPress: () async {
        shouldDelete = true;
      },
      btnOkText: 'Ok',
    ).show();

    if (shouldDelete && context.mounted) {
      final cubit = context.read<ProductsCubit>();

      await Future.delayed(const Duration(milliseconds: 200));
      if (context.mounted) {
        showLoadingDialog(context);
        await Future.delayed(const Duration(milliseconds: 600));
      }
      await cubit.deleteProduct(productId: productId);

      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }

    return shouldDelete;
  }
}
