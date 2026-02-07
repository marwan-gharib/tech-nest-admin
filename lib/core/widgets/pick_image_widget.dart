import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_nest_admin/core/state/image/image_provider.dart';

class PickImageWidget extends ConsumerWidget {
  const PickImageWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final img = ref.watch(imageProvider);
    final notifire = ref.read(imageProvider.notifier);

    return SizedBox(
      width: 60,
      height: 60,
      child: img != null
          ? GestureDetector(
              onTap: () => notifire.clear(),
              child: CircleAvatar(
                radius: 30,
                backgroundImage: FileImage(File(img.path)),
                backgroundColor: Theme.of(context).colorScheme.onSecondary,
              ),
            )
          : GestureDetector(
              onTap: () async => await notifire.pickImage(),
              child: Icon(
                Icons.camera_alt_sharp,
                color: Theme.of(context).colorScheme.secondary,
                size: 28,
              ),
            ),
    );
  }
}
