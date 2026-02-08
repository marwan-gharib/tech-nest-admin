import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomGridWidget<T> extends StatelessWidget {
  final bool isLoading;
  final List<T> items;
  final Widget skeltonWidget;
  final Widget Function(T item) itemBuilder;

  const CustomGridWidget({
    super.key,
    required this.isLoading,
    required this.items,
    required this.skeltonWidget,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: isLoading ? 12 : items.length,
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      padding: const EdgeInsets.only(top: 20, bottom: 110, left: 10, right: 10),
      itemBuilder: (context, i) {
        final item = !isLoading ? items[i] : null;

        return Skeletonizer(
          enabled: isLoading,
          child: isLoading ? skeltonWidget : itemBuilder(item as T),
        );
      },
    );
  }
}
