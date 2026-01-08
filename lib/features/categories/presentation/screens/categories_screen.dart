import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/constants/api_keys.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';
import 'package:tech_nest_admin/core/params/category_params.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/custom_dialoge.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Container(
          margin: EdgeInsets.all(10),
          child: ListView.builder(
            itemBuilder: (context, index) {
              return Card();
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final cubit = context.read<CategoriesCubit>();

            final String? name = await showDialog<String>(
              context: context,
              builder: (context) => const CustomDialoge(),
            );

            if (name != null) {
              cubit.addCategory(
                params: CategoryParams(
                  token: sl<CacheService>().get(ApiKeys.token) as String,
                ),
              );
            }
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
