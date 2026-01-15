import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';

class PickImageWidget extends StatelessWidget {
  const PickImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      buildWhen: (previous, current) =>
          current is CategoriesImagePicked || previous is CategoriesImagePicked,
      builder: (context, state) {
        final cubit = context.read<CategoriesCubit>();

        return SizedBox(
          width: 48,
          height: 48,
          child: state is CategoriesImagePicked
              ? CircleAvatar(
                  radius: 24,
                  backgroundImage: FileImage(File(state.img.path)),
                )
              : GestureDetector(
                  onTap: () async => await cubit.pickCategoryPicture(),
                  child: const Icon(
                    Icons.camera_alt_sharp,
                    color: AppColors.eye,
                    size: 28,
                  ),
                ),
        );
      },
    );
  }
}
