import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/add_category_use_case.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/delete_category_use_case.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/get_categories_use_case.dart';
import 'package:tech_nest_admin/features/categories/domain/use_cases/update_category_use_case.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final AddCategoryUseCase _addCategoryUseCase;
  final UpdateCategoryUseCase _updateCategoryUseCase;
  final DeleteCategoryUseCase _deleteCategoryUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  XFile? _categoryPicture;

  XFile? get categoryPicture => _categoryPicture;

  CategoriesCubit(
    this._addCategoryUseCase,
    this._updateCategoryUseCase,
    this._deleteCategoryUseCase,
    this._getCategoriesUseCase,
  ) : super(CategoriesInitial());

  Future<void> addCategory({required String categoryName}) async {
    final currentState = state;
    if (currentState is! CategoriesLoaded) return;

    final res = await _addCategoryUseCase.call(categoryName: categoryName);

    res.fold((failure) => emit(CategoriesFailed(message: failure.message)), (
      newCategory,
    ) {
      final updatedList = List<CategoriesEntity>.from(currentState.categories)
        ..add(newCategory);

      emit(CategoriesLoaded(categories: updatedList));
    });
  }

  Future<void> updateCategory({required CategoryParams params}) async {
    final currentState = state;
    if (currentState is! CategoriesLoaded) return;

    final res = await _updateCategoryUseCase.call(params: params);

    res.fold((failure) => emit(CategoriesFailed(message: failure.message)), (
      updatedCategory,
    ) {
      final List<CategoriesEntity> updatedList = currentState.categories
          .map((c) => c.id == params.id ? updatedCategory : c)
          .toList();

      emit(CategoriesLoaded(categories: updatedList));
    });
  }

  Future<void> deleteCategory({required int categoryId}) async {
    final currentState = state;
    if (currentState is! CategoriesLoaded) return;

    final res = await _deleteCategoryUseCase.call(categoryId: categoryId);

    res.fold((failure) => emit(CategoriesFailed(message: failure.message)), (
      _,
    ) {
      final List<CategoriesEntity> updatedList = currentState.categories
          .where((e) => e.id != categoryId)
          .toList();

      emit(CategoriesLoaded(categories: updatedList));
    });
  }

  Future<void> fetchCategory() async {
    emit(CategoriesLoading());

    final res = await _getCategoriesUseCase.call();

    res.fold(
      (failure) => emit(CategoriesFailed(message: failure.message)),
      (categories) => emit(CategoriesLoaded(categories: categories)),
    );
  }

  Future<void> pickCategoryPicture() async {
    emit(CategoriesLoading());
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (img != null) {
      _categoryPicture = img;
      emit(CategoriesImagePicked(img));
    }
  }
}
