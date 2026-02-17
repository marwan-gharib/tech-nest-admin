import 'package:flutter/material.dart';

class CustomGridWidget<T> extends StatelessWidget {
  final List<T> items;
  final bool isScrolling;
  final Widget Function(T item) itemBuilder;

  const CustomGridWidget({
    required this.items,
    required this.itemBuilder,
    this.isScrolling = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsetsGeometry.only(
            top: 10,
            bottom: 20,
            left: 10,
            right: 10,
          ),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              childCount: items.length,
              (context, index) => itemBuilder(items[index]),
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.8,
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: isScrolling
              ? const Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(child: CircularProgressIndicator()),
                )
              : const SizedBox(height: 70),
        ),
      ],
    );
  }
}
