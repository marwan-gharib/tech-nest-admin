import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/errors/failures/failure.dart';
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

  CategoriesCubit(
    this._addCategoryUseCase,
    this._updateCategoryUseCase,
    this._deleteCategoryUseCase,
    this._getCategoriesUseCase,
  ) : super(CategoriesInitial());

  Future<void> addCategory({required CategoryParams params}) async {
    emit(CategoriesLoading());

    final res = await _addCategoryUseCase.call(params: params);

    res.fold((failure) {
      emit(
        CategoriesFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message!,
        ),
      );
    }, (_) => emit(CategoriesSuccess()));
  }

  Future<void> updateCategory({required CategoryParams params}) async {
    emit(CategoriesLoading());

    final res = await _updateCategoryUseCase.call(params: params);

    res.fold((failure) {
      emit(
        CategoriesFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message!,
        ),
      );
    }, (_) => emit(CategoriesSuccess()));
  }

  Future<void> deleteCategory({required CategoryParams params}) async {
    emit(CategoriesLoading());

    final res = await _deleteCategoryUseCase.call(params: params);

    res.fold((failure) {
      emit(
        CategoriesFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message!,
        ),
      );
    }, (_) => emit(CategoriesSuccess()));
  }

  Future<void> fetchCategory({required String token}) async {
    emit(CategoriesLoading());

    final res = await _getCategoriesUseCase.call(token: token);

    res.fold((failure) {
      emit(
        CategoriesFailed(
          message: failure is ServerFailure
              ? failure.errModel.message
              : failure.message!,
        ),
      );
    }, (categories) => emit(CategoriesLoaded(categories: categories)));
  }
}
