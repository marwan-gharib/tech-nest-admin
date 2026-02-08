import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/domain/entities/categories_entity.dart';
import 'package:tech_nest_admin/core/domain/usecases/get_categories_use_case.dart';

part 'categories_state.dart';

class FetchCategoriesCubit extends Cubit<CategoriesState> {
  final GetCategoriesUseCase _getCategoriesUseCase;

  FetchCategoriesCubit(this._getCategoriesUseCase) : super(const CategoriesInitial());

  Future<void> fetchCategories() async {
    emit(const CategoriesLoading());

    final res = await _getCategoriesUseCase.call();

    res.fold(
      (failure) => emit(CategoriesFailed(message: failure.message)),
      (categories) => emit(CategoriesLoaded(categories: categories)),
    );
  }
}
