import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tech_nest_admin/core/constants/assets.dart';
import 'package:tech_nest_admin/core/constants/endpoints.dart';

class ItemCard extends StatefulWidget {
  final String name;
  final String? imgUrl;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;
  final double? price;

  const ItemCard({
    required this.name,
    required this.imgUrl,
    required this.onEdit,
    required this.onDelete,
    super.key,
    this.onTap,
    this.price,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: widget.onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Card(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _imgWidget(context),
                    const SizedBox(height: 16),
                    _lablesAndDeleteButton(context),
                  ],
                ),
              ),
            ),
          ),
          _editButton(context),
        ],
      ),
    );
  }

  SizedBox _imgWidget(BuildContext context) {
    return SizedBox(
      height: 120,
      width: MediaQuery.of(context).size.width * 0.5,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(15),
        child: CachedNetworkImage(
          memCacheHeight: 300,
          memCacheWidth: 300,
          fit: BoxFit.cover,
          imageUrl: "${Endpoints.baseUrl}${widget.imgUrl}",
          placeholder: (context, url) => Center(
            child: SpinKitWaveSpinner(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          errorWidget: (context, url, error) => Image.asset(
            Assets.brokenImage,
            color: Theme.of(context).shadowColor,
          ),
        ),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                if (widget.price != null)
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${widget.price} ',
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
            onTap: widget.onDelete,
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
        onTap: widget.onEdit,
        child: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.secondary,
          radius: 16,
          child: Icon(
            Icons.edit_outlined,
            size: 18,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
      ),
    );
  }
}
