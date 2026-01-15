part of 'categories_cubit.dart';

@immutable
sealed class CategoriesState extends Equatable {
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

  CategoriesLoaded cobyWith({List<CategoriesEntity>? categories}) {
    return CategoriesLoaded(categories: categories ?? this.categories);
  }

  @override
  List<Object?> get props => [categories];
}

final class CategoriesFailed extends CategoriesState {
  final String message;

  const CategoriesFailed({required this.message});

  CategoriesFailed cobyWith({String? message}) {
    return CategoriesFailed(message: message ?? this.message);
  }

  @override
  List<Object?> get props => [message];
}

final class CategoriesImagePicked extends CategoriesState {
  final XFile img;

  const CategoriesImagePicked(this.img);

  @override
  List<Object?> get props => [img.path];
}
