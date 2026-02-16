import 'package:flutter/material.dart';

class CustomGridWidget<T> extends StatelessWidget {
  final ScrollController? scrollController;
  final List<T> items;
  final Widget Function(T item) itemBuilder;

  const CustomGridWidget({
    required this.items,
    required this.itemBuilder,
    this.scrollController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      controller: scrollController,
      itemCount: items.length,
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      padding: const EdgeInsets.only(top: 20, bottom: 110, left: 10, right: 10),
      itemBuilder: (context, i) {
        final item = items[i];

        return itemBuilder(item);
      },
    );
  }
}
