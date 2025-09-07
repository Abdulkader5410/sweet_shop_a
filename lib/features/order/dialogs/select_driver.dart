import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/utilities/snakBar.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_cubit.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_state.dart';
import 'package:sweet_shop_a/features/order/cubit/all%20orders%20cubit/all_orders_cubit.dart';
import 'package:sweet_shop_a/main.dart';

void selectDriver(BuildContext context, String orderID) {
  TextTheme myTextTheme = Theme.of(context).textTheme;
  final selectDriverCubit = context.read<DriverCubit>();
  final allOrdersCubit = context.read<AllOrdersCubit>();

  showDialog(
    context: context,
    builder: (context) {
      selectDriverCubit.getAllDrivers();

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
                  AppLocale.get(AppLocale.driveres),
                  style: myTextTheme.titleMedium,
                ),
                const SizedBox(
                  height: 50,
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                  child: BlocBuilder<DriverCubit, DriverState>(
                    builder: (context, state) {
                      if (state is DriverLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (state is DriverFailure) {
                        return Center(
                          child: Text(state.errMsg),
                        );
                      } else if (state is DriverLoaded) {
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    AppLocale.get(AppLocale.numDriver),
                                    style: myTextTheme.displayLarge,
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    AppLocale.get(AppLocale.driverName),
                                    style: myTextTheme.displayLarge,
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    AppLocale.get(AppLocale.phoneDriver),
                                    style: myTextTheme.displayLarge,
                                  ),
                                ),
                                const SizedBox(
                                  width: 70,
                                ),
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    AppLocale.get(AppLocale.rateDriver),
                                    style: myTextTheme.displayLarge,
                                  ),
                                ),
                                const SizedBox(
                                  width: 100,
                                ),
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    AppLocale.get(AppLocale.orders),
                                    style: myTextTheme.displayLarge,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 25,
                            ),
                            SizedBox(
                              height: h - 350,
                              child: ListView.builder(
                                itemCount: state.d.results,
                                itemBuilder: (context, index) {
                                  return FutureBuilder(
                                      future:
                                          allOrdersCubit.getCountOrdersOfDriver(
                                              state.d.doc![index].id),
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return const SizedBox.shrink();
                                        } else if (snapshot.hasData) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 8.0),
                                            child: InkWell(
                                              onTap: () async {
                                                allOrdersCubit.setDriver(
                                                    id: orderID,
                                                    dr: {
                                                      "delivery":
                                                          state.d.doc![index].id
                                                    });
                                                Future.delayed(
                                                    const Duration(seconds: 1), () {
                                                  allOrdersCubit.getAllOrder();
                                                });
                                              },
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    width: 30,
                                                    child: Text(
                                                      "${index + 1}",
                                                      style: myTextTheme
                                                          .displayLarge,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 60,
                                                  ),
                                                  SizedBox(
                                                    width: 70,
                                                    child: Text(
                                                      state.d.doc![index].name,
                                                      style: myTextTheme
                                                          .displayLarge,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 20,
                                                  ),
                                                  SizedBox(
                                                    width: 90,
                                                    child: Text(
                                                      state.d.doc![index].phone,
                                                      style: myTextTheme
                                                          .displayLarge,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 50,
                                                  ),
                                                  Text(
                                                    "${state.d.doc![index].ratingsAverage}",
                                                    style: myTextTheme
                                                        .displayLarge,
                                                  ),
                                                  const SizedBox(
                                                    width: 0,
                                                  ),
                                                  SizedBox(
                                                      width: 150,
                                                      child: Row(
                                                        children: [
                                                          RatingBar.builder(
                                                            allowHalfRating:
                                                                true,
                                                            updateOnDrag: false,
                                                            initialRating:
                                                                double.parse(
                                                                    "${state.d.doc![index].ratingsAverage}"),
                                                            itemSize: 20,
                                                            itemBuilder:
                                                                (context,
                                                                    index) {
                                                              return const Icon(
                                                                Icons
                                                                    .star_rate_rounded,
                                                                size: 15,
                                                                color: Colors
                                                                    .amber,
                                                              );
                                                            },
                                                            onRatingUpdate:
                                                                (value) {},
                                                          ),
                                                        ],
                                                      )),
                                                  const SizedBox(
                                                    width: 0,
                                                  ),
                                                  Text(
                                                    "${snapshot.data ?? 0}",
                                                    style: myTextTheme
                                                        .displayLarge,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        } else {
                                          return Container(color: Colors.red);
                                        }
                                      });
                                },
                              ),
                            ),
                          ],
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
