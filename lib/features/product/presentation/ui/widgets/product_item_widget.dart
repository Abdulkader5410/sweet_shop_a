import 'package:flutter/material.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/main.dart';

class ProductItemWidget extends StatelessWidget {
  final String image, name;
  const ProductItemWidget({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: w / 7,
      height: h / 3.5,
      child: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  16,
                ),
                topRight: Radius.circular(16),
              ),
            ),
            child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(
                    12,
                  ),
                  topRight: Radius.circular(12),
                ),
                child: Image.network(
                  image,
                  width: w / 7,
                  height: h / 4,
                  fit: BoxFit.fill,
                )),
          ),
          const SizedBox(
            height: 2,
          ),
          Container(
            width: (w / 7),
            height: h / 10,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: SizedBox(
                width: (w / 8),
                child: Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(overflow: TextOverflow.ellipsis),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
