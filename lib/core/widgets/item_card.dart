import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/constants/assets.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';

class ItemCard extends StatelessWidget {
  final String name;
  final String? imgUrl;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final double? price;

  const ItemCard({
    super.key,
    required this.name,
    required this.imgUrl,
    required this.onEdit,
    required this.onDelete,
    this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Card(
            color: Theme.of(context).colorScheme.secondary,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _imgWidget(context),
                  SizedBox(height: 16),
                  _lablesAndDeleteButton(context),
                ],
              ),
            ),
          ),
        ),
        _editButton(context),
      ],
    );
  }

  SizedBox _imgWidget(BuildContext context) {
    return SizedBox(
      height: 120,
      width: MediaQuery.of(context).size.width * 0.5,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(15),
        child: imgUrl != null
            ? Image.network(
                "${Endpoints.baseUrl}$imgUrl",
                loadingBuilder: (context, child, loadingProgress) {
                  return loadingProgress == null
                      ? child
                      : Center(
                          child: RepaintBoundary(
                            child: SpinKitWaveSpinner(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        );
                },
                fit: BoxFit.cover,
              )
            : Image.asset(Assets.brokenImage),
      ),
    );
  }

  Padding _lablesAndDeleteButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
                if (price != null)
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$price ',
                          style: Theme.of(context).textTheme.labelMedium!
                              .copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                        TextSpan(
                          text: '\$',
                          style: Theme.of(context).textTheme.labelMedium!
                              .copyWith(
                                color: Theme.of(context).colorScheme.tertiary,
                              ),
                        ),
                      ],
                    ),
                    style: Theme.of(context).textTheme.labelMedium!,
                  ),
              ],
            ),
          ),
          InkWell(
            onTap: onDelete,
            child: Icon(
              Icons.delete,
              size: 24,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Positioned _editButton(BuildContext context) {
    return Positioned(
      top: 0,
      right: 10,
      child: InkWell(
        onTap: onEdit,
        child: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.outlineVariant,
          radius: 16,
          child: Icon(
            Icons.edit_outlined,
            size: 18,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      ),
    );
  }
}
