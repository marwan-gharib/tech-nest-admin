part of 'fetch_categories_cubit.dart';

@immutable
abstract class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object?> get props => [];
}

final class CategoriesInitial extends CategoriesState {
  const CategoriesInitial();
}

final class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

final class CategoriesLoaded extends CategoriesState {
  final List<CategoriesEntity> categories;

  const CategoriesLoaded({required this.categories});

  @override
  List<Object?> get props => [categories];
}

final class CategoriesFailed extends CategoriesState {
  final String message;

  const CategoriesFailed({required this.message});

  @override
  List<Object?> get props => [message];
}
