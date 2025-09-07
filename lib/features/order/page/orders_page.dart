import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/core/utilities/snakBar.dart';
import 'package:sweet_shop_a/features/order/cubit/all%20orders%20cubit/all_orders_cubit.dart';
import 'package:sweet_shop_a/features/order/cubit/all%20orders%20cubit/all_orders_state.dart';
import 'package:sweet_shop_a/features/order/cubit/status%20cubit/status_cubit.dart';
import 'package:sweet_shop_a/features/order/cubit/status%20cubit/status_state.dart';
import 'package:sweet_shop_a/features/order/dialogs/adds_dialog.dart';
import 'package:sweet_shop_a/features/order/dialogs/get_prod.dart';
import 'package:sweet_shop_a/features/order/dialogs/select_driver.dart';
import 'package:sweet_shop_a/main.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({
    super.key,
  });

  @override
  State<OrderPage> createState() => _OrderPagePageState();
}

class _OrderPagePageState extends State<OrderPage> {
  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    return BlocProvider(
      create: (context) =>
          AllOrdersCubit(DioConsumer(dio: Dio()))..getAllOrder(),
      lazy: true,
      child: Directionality(
        textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  AppLocale.get(AppLocale.orders),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
          body: BlocBuilder<AllOrdersCubit, AllOrdersState>(
            builder: (context, state) {
              if (state is AllOrdersLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is AllOrdersLoaded) {
                return Container(
                    padding: const EdgeInsets.all(16),
                    width: w,
                    height: h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: orderRowWidget(context, state));
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}

Widget orderRowWidget(BuildContext context, AllOrdersLoaded order) {
  String formateMinutes(int min) {
    if (min < 0) {
      return "0 دقيقة";
    }
    int hours = min ~/ 60;
    int m = min % 60;

    if (hours == 0) {
      return " $m دقيقة ";
    } else if (m == 0) {
      return " $hours ${hours == 1 ? "ساعة" : "ساعات"} ";
    } else {
      return " $hours ${hours == 1 ? "ساعة" : "ساعات"} و $m دقيقة";
    }
  }

  double xx = 50, yy = 50;

  Widget buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 25,
        ),
        SizedBox(
            width: 80,
            child: Text(
              AppLocale.get(AppLocale.orderId),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 75,
        ),
        SizedBox(
            width: 120,
            child: Text(
              AppLocale.get(AppLocale.customerMobile),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 50,
        ),
        SizedBox(
            width: 100,
            child: Text(
              AppLocale.get(AppLocale.withDelevieryTitle),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 60,
        ),
        SizedBox(
            width: 100,
            child: Text(
              AppLocale.get(AppLocale.totalPrice),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 65,
        ),
        SizedBox(
            width: 100,
            child: Text(
              AppLocale.get(AppLocale.paidStatus),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 25,
        ),
        SizedBox(
            width: 170,
            child: Text(
              AppLocale.get(AppLocale.duration),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 25,
        ),
        SizedBox(
            width: 100,
            child: Text(
              AppLocale.get(AppLocale.priceDelivery),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 90,
        ),
        SizedBox(
            width: 120,
            child: Text(
              AppLocale.get(AppLocale.ordercreatedAt),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 60,
        ),
        SizedBox(
            width: 120,
            child: Text(
              AppLocale.get(AppLocale.status),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 25,
        ),
      ],
    );
  }

  Widget buildCell(
    String text, {
    required BuildContext context,
    required bool isStatus,
  }) {
    if (isStatus) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
              height: 25,
              width: 25,
              child: Icon(Icons.arrow_drop_down_rounded)),
          Text(
            text,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
                color: (text == "تحضير" || text == "Preparation") && isStatus
                    ? Colors.red.withOpacity(0.8)
                    : (text == "توصيل" || text == "Delivery") && isStatus
                        ? Colors.blue.withOpacity(0.8)
                        : (text == "مكتمل" || text == "Completed") && isStatus
                            ? Colors.green.withOpacity(0.8)
                            : darkTheme
                                ? lightColor
                                : darkColor),
          )
        ],
      );
    } else {
      return Text(
        text,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.start,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
            color: (text == "تحضير" || text == "Preparation") && isStatus
                ? Colors.red.withOpacity(0.8)
                : (text == "توصيل" || text == "Delivery") && isStatus
                    ? Colors.blue.withOpacity(0.8)
                    : (text == "مكتمل" || text == "Completed") && isStatus
                        ? Colors.green.withOpacity(0.8)
                        : darkTheme
                            ? lightColor
                            : darkColor),
      );
    }
  }

  return Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      children: [
        buildHeader(context),
        const SizedBox(height: 20),
        BlocConsumer<AllOrdersCubit, AllOrdersState>(
          listener: (context, state) {
            if (state is DeleteOrderSuccess) {
              ShowSnakBar().MessageSnakBar(
                  context: context, message: AppLocale.get(AppLocale.ok));
            } else if (state is DeleteOrderFailure) {
              ShowSnakBar()
                  .ErrorSnakBar(context: context, message: state.errMsg);
            }
          },
          builder: (context, state) {
            return Expanded(
              child: ListView.builder(
                itemCount: order.o.results,
                itemBuilder: (context, index) {
                  final ord = order.o.doc![index];

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 25,
                        ),
                        SizedBox(
                            width: 80,
                            child: buildCell(
                                isStatus: false,
                                "${index + 1}",
                                context: context)),
                        const SizedBox(
                          width: 75,
                        ),
                        SizedBox(
                            width: 120,
                            child: buildCell(
                                isStatus: false,
                                isAr
                                    ? ord.user['phone'].toString()
                                    : ord.user['phone'].toString(),
                                context: context)),
                        const SizedBox(
                          width: 50,
                        ),
                        SizedBox(
                            width: 100,
                            child: buildCell(
                                isStatus: false,
                                ord.withDelivery
                                    ? "${AppLocale.get(AppLocale.withDeleviery)}"
                                    : "${AppLocale.get(AppLocale.withoutDeleviery)}",
                                context: context)),
                        const SizedBox(
                          width: 60,
                        ),
                        SizedBox(
                            width: 100,
                            child: buildCell(
                                isStatus: false,
                                "${ord.total.round()}    ل.س",
                                context: context)),
                        const SizedBox(
                          width: 65,
                        ),
                        SizedBox(
                            width: 100,
                            child: buildCell(
                                isStatus: false,
                                "${isAr ? ord.paidStatus['ar'] : ord.paidStatus['en']}",
                                context: context)),
                        const SizedBox(
                          width: 25,
                        ),
                        SizedBox(
                            width: 170,
                            child: buildCell(
                                ord.withDelivery == true
                                    ? formateMinutes(ord.duration.round())
                                    : "0.0",
                                isStatus: false,
                                context: context)),
                        const SizedBox(
                          width: 25,
                        ),
                        SizedBox(
                            width: 100,
                            child: buildCell(
                                isStatus: false,
                                "${ord.priceDelivery.round()}    ل.س",
                                context: context)),
                        const SizedBox(
                          width: 90,
                        ),
                        SizedBox(
                            width: 120,
                            child: buildCell(
                                isStatus: false,
                                ord.createdAt.toString().split('T').first,
                                context: context)),
                        const SizedBox(
                          width: 60,
                        ),
                        InkWell(
                          onTapDown: (details) {
                            xx = details.globalPosition.dx;
                            yy = details.globalPosition.dy;
                          },
                          onTap: () {
                            showMenu(
                              context: context,
                              surfaceTintColor:
                                  darkTheme ? darkPrimaryColor : lightColor,
                              color: darkTheme ? darkPrimaryColor : lightColor,
                              position:
                                  RelativeRect.fromLTRB(xx, yy, w - xx, h - yy),
                              items: ord.withDelivery
                                  ? [
                                      CheckedPopupMenuItem(
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  "ar"
                                              ? "تحضير"
                                              : "Preparation",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(
                                                  color: Colors.red
                                                      .withOpacity(0.8)),
                                        ),
                                        onTap: () {
                                          context
                                              .read<StatusCubit>()
                                              .updateStatus(
                                                  ord.idOrder,
                                                  "تحضير",
                                                  "Preparation",
                                                  index);
                                          context.read<StatusCubit>().updated =
                                              true;
                                          context.read<StatusCubit>().ind =
                                              index;
                                        },
                                      ),
                                      CheckedPopupMenuItem(
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  "ar"
                                              ? "توصيل"
                                              : "Delivery",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(
                                                  color: Colors.blue
                                                      .withOpacity(0.8)),
                                        ),
                                        onTap: () {
                                          context
                                              .read<StatusCubit>()
                                              .updateStatus(ord.idOrder,
                                                  "توصيل", "Delivery", index);
                                          context.read<StatusCubit>().updated =
                                              true;
                                          context.read<StatusCubit>().ind =
                                              index;
                                        },
                                      ),
                                      CheckedPopupMenuItem(
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  "ar"
                                              ? "مكتمل"
                                              : "Completed",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(
                                                  color: Colors.green
                                                      .withOpacity(0.8)),
                                        ),
                                        onTap: () {
                                          context
                                              .read<StatusCubit>()
                                              .updateStatus(ord.idOrder,
                                                  "مكتمل", "Completed", index);
                                          context.read<StatusCubit>().updated =
                                              true;
                                          context.read<StatusCubit>().ind =
                                              index;
                                        },
                                      ),
                                    ]
                                  : [
                                      CheckedPopupMenuItem(
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  "ar"
                                              ? "تحضير"
                                              : "Preparation",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(
                                                  color: Colors.red
                                                      .withOpacity(0.8)),
                                        ),
                                        onTap: () {
                                          context
                                              .read<StatusCubit>()
                                              .updateStatus(
                                                  ord.idOrder,
                                                  "تحضير",
                                                  "Preparation",
                                                  index);
                                          context.read<StatusCubit>().updated =
                                              true;
                                          context.read<StatusCubit>().ind =
                                              index;
                                        },
                                      ),
                                      CheckedPopupMenuItem(
                                        child: Text(
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  "ar"
                                              ? "مكتمل"
                                              : "Completed",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium!
                                              .copyWith(
                                                  color: Colors.green
                                                      .withOpacity(0.8)),
                                        ),
                                        onTap: () {
                                          context
                                              .read<StatusCubit>()
                                              .updateStatus(ord.idOrder,
                                                  "مكتمل", "Completed", index);
                                          context.read<StatusCubit>().updated =
                                              true;
                                          context.read<StatusCubit>().ind =
                                              index;
                                        },
                                      ),
                                    ],
                            );
                          },
                          child: BlocBuilder<StatusCubit, StatusState>(
                            buildWhen: (previous, current) =>
                                index == context.read<StatusCubit>().ind,
                            builder: (context, state) {
                              if (index == context.read<StatusCubit>().ind) {
                                log("ok");
                                if (state is StatusLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                } else if (state is StatusLoaded) {
                                  return SizedBox(
                                      width: 120,
                                      child: buildCell(
                                          isStatus: true,
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  'ar'
                                              ? context
                                                      .read<StatusCubit>()
                                                      .updated
                                                  ? "${state.o.doc.status['ar']}"
                                                  : "${ord.status['ar']}"
                                              : context
                                                      .read<StatusCubit>()
                                                      .updated
                                                  ? "${state.o.doc.status['en']}"
                                                  : "${ord.status['en']}",
                                          context: context));
                                } else {
                                  log("no");

                                  return SizedBox(
                                      width: 120,
                                      child: buildCell(
                                          isStatus: true,
                                          localization.currentLocale!
                                                      .languageCode ==
                                                  'ar'
                                              ? "${ord.status['ar']}"
                                              : "${ord.status['en']}",
                                          context: context));
                                }
                              } else {
                                return SizedBox(
                                    width: 120,
                                    child: buildCell(
                                        isStatus: true,
                                        localization.currentLocale!
                                                    .languageCode ==
                                                'ar'
                                            ? "${ord.status['ar']}"
                                            : "${ord.status['en']}",
                                        context: context));
                              }
                            },
                          ),
                        ),
                        SizedBox(
                          width: 25,
                          child: InkWell(
                              onTapDown: (details) {
                                xx = details.globalPosition.dx;
                                yy = details.globalPosition.dy;
                              },
                              onTap: () {
                                showMenu(
                                  surfaceTintColor:
                                      darkTheme ? darkPrimaryColor : lightColor,
                                  color:
                                      darkTheme ? darkPrimaryColor : lightColor,
                                  context: context,
                                  position: RelativeRect.fromLTRB(
                                      xx, yy, w - xx, h - yy),
                                  items: ord.withDelivery
                                      ? [
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              AppLocale.get(AppLocale.delete),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              context
                                                  .read<AllOrdersCubit>()
                                                  .deleteOrder(id: ord.idOrder);
                                            },
                                          ),
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              AppLocale.get(
                                                  AppLocale.selectDriver),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              if (ord.deliveryID == null) {
                                                selectDriver(
                                                    context, ord.idOrder);
                                              } else {
                                                ShowSnakBar().MessageSnakBar(
                                                    context: context,
                                                    message:
                                                        "تم وضع سائق لهذا الطلب بالفعل");
                                              }
                                            },
                                          ),
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              "عرض المنتجات",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              getProds(context, ord.cart);
                                            },
                                          ),
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              "عرض الإضافات",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              getAdds(context, ord.idOrder,
                                                  ord.priceExtesion);
                                            },
                                          ),
                                        ]
                                      : [
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              AppLocale.get(AppLocale.delete),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              context
                                                  .read<AllOrdersCubit>()
                                                  .deleteOrder(id: ord.idOrder);
                                            },
                                          ),
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              "عرض المنتجات",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              getProds(context, ord.cart);
                                            },
                                          ),
                                          CheckedPopupMenuItem(
                                            child: Text(
                                              "عرض الإضافات",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            onTap: () {
                                              getAdds(context, ord.idOrder,
                                                  ord.priceExtesion);
                                            },
                                          ),
                                        ],
                                );
                              },
                              child: const Icon(Icons.more_vert)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    ),
  );
}
