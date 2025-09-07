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
import 'package:sweet_shop_a/main.dart';

void getAdds(BuildContext context, String orderID, double priceExtesion) {
  TextTheme myTextTheme = Theme.of(context).textTheme;
  final addsCubit = context.read<AddsCubit>();

  showDialog(
    context: context,
    builder: (context) {
      addsCubit.getAllAdds(orderId: orderID);

      return Directionality(
        textDirection: localization.currentLocale!.languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: AlertDialog(
          content: SizedBox(
            width: 600,
            height: h,
            child: Column(
              children: [
                Text(
                  "الإضافات الخاصة بهذا الطلب",
                  style: myTextTheme.titleMedium,
                ),
                const SizedBox(
                  height: 50,
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                  child: BlocBuilder<AddsCubit, AddsState>(
                    builder: (context, state) {
                      if (state is AddsLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (state is AddsFailure) {
                        return Center(
                          child: Text(state.errMsg),
                        );
                      } else if (state is AddsLoaded) {
                        return SizedBox(
                          height: h - 250,
                          child: ListView.builder(
                            itemCount: state.adds.results,
                            itemBuilder: (context, index) {
                              return Center(
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Brightness.dark ==
                                              Theme.of(context).brightness
                                          ? darkColor
                                          : lightPrimaryColor),
                                  width: 350,
                                  height: 350,
                                  margin: EdgeInsets.all(12),
                                  padding: EdgeInsets.all(12),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "${index + 1}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      SizedBox(
                                        height: 200,
                                        width: 200,
                                        child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: Image.network(
                                                state.adds.doc![index].image!)),
                                      ),
                                      const SizedBox(
                                        height: 25,
                                      ),
                                      Text(
                                        state.adds.doc![index].description,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium,
                                      ),
                                      const SizedBox(
                                        height: 25,
                                      ),
                                      Text(
                                        "سعر الإضافات هو : $priceExtesion ل.س",
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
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
