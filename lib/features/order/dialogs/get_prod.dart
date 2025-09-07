import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_cubit.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_state.dart';
import 'package:sweet_shop_a/features/order/cubit/adds%20cubit/adds_cubit.dart';
import 'package:sweet_shop_a/features/order/cubit/adds%20cubit/adds_state.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_event.dart';
import 'package:sweet_shop_a/main.dart';

import '../../product/presentation/bloc/all product bloc/all_product_state.dart';

void getProds(BuildContext context, List<dynamic> cart) {
  TextTheme myTextTheme = Theme.of(context).textTheme;

  showDialog(
    context: context,
    builder: (context) {
      return Directionality(
        textDirection: localization.currentLocale!.languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: AlertDialog(
          content: SizedBox(
            width: 400,
            height: h,
            child: Column(
              children: [
                Text(
                  "المنتجات الخاصة لهذا الطلب",
                  style: myTextTheme.titleMedium,
                ),
                const SizedBox(
                  height: 50,
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                  child: SizedBox(
                    height: h - 250,
                    child: ListView.builder(
                      itemCount: cart.length,
                      itemBuilder: (context, index) {
                        return Center(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Brightness.dark ==
                                        Theme.of(context).brightness
                                    ? darkColor
                                    : lightPrimaryColor),
                            width: 200,
                            height: 200,
                            margin: const EdgeInsets.all(12),
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  "المنتج رقم ${index + 1}",
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                Text(
                                  localization.currentLocale!.languageCode ==
                                          'ar'
                                      ? "اسم المنتج ${cart[index]['product']['name']['ar']}"
                                      : "اسم المنتج ${cart[index]['product']['name']['en']}",
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                                Text(
                                  "الكمية هي : ${cart[index]['quantity'].toString()}",
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
