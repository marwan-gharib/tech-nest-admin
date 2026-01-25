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

  const ProductsLoaded({required this.products});

  @override
  List<Object> get props => [products];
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
