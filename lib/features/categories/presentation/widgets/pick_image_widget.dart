import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/features/categories/presentation/riverpod/category_image_notifire.dart';

class PickImageWidget extends ConsumerWidget {
  const PickImageWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final img = ref.watch(categoryImageProvider);
    final notifire = ref.read(categoryImageProvider.notifier);

    return SizedBox(
      width: 60,
      height: 60,
      child: img != null
          ? GestureDetector(
              onTap: () => notifire.clear(),
              child: CircleAvatar(
                radius: 30,
                backgroundImage: FileImage(File(img.path)),
              ),
            )
          : GestureDetector(
              onTap: () async => await notifire.pickImage(),
              child: Icon(
                Icons.camera_alt_sharp,
                color: AppColors.eye,
                size: 28,
              ),
            ),
    );
  }
}
