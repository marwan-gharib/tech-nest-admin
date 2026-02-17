part of 'products_cubit.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object> get props => [];
}

final class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

final class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

final class ProductsLoaded extends ProductsState {
  final List<ProductEntity> products;
  final bool isLoadingMore;
  final bool hasReachedMax;

  const ProductsLoaded({
    required this.products,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
  });

  ProductsLoaded copyWith({
    List<ProductEntity>? products,
    bool? isLoadingMore,
    bool? hasReachedMax,
  }) {
    return ProductsLoaded(
      products: products ?? this.products,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object> get props => [products, isLoadingMore, hasReachedMax];
}

final class ProductsFailed extends ProductsState {
  final String message;
  const ProductsFailed({required this.message});

  @override
  List<Object> get props => [message];
}

final class DeletingProductSuccess extends ProductsState {
  const DeletingProductSuccess();
}
