import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/customer/cubit/customer_cubit.dart';
import 'package:sweet_shop_a/features/customer/cubit/customer_state.dart';
import 'package:sweet_shop_a/main.dart';

class CustomerPage extends StatefulWidget {
  const CustomerPage({
    super.key,
  });

  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    return BlocProvider(
      create: (context) =>
          CustomerCubit(DioConsumer(dio: Dio()))..getAllCustomers(),
      lazy: true,
      child: Directionality(
        textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            scrolledUnderElevation: 0,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  AppLocale.get(AppLocale.customers),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
          body: BlocBuilder<CustomerCubit, CustomerState>(
            builder: (context, state) {
              if (state is CustomerLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is CustomerLoaded) {
                return Container(
                    padding: const EdgeInsets.all(16),
                    width: w,
                    height: h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: customerWidget(context, state));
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

Widget customerWidget(BuildContext context, CustomerLoaded customer) {
  double xx = 50, yy = 50;

  Widget buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 25),
        SizedBox(
          width: 150,
          child: Text(
            AppLocale.get(AppLocale.customerId),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        SizedBox(
          width: 200,
          child: Text(
            AppLocale.get(AppLocale.customerName),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        SizedBox(
          width: 200,
          child: Text(
            AppLocale.get(AppLocale.customerEmail),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        SizedBox(
          width: 200,
          child: Text(
            AppLocale.get(AppLocale.customerMobile),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        SizedBox(
          width: 200,
          child: Text(
            AppLocale.get(AppLocale.status),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 25,
        ),
      ],
    );
  }

  Widget buildCell(String text, {required BuildContext context}) {
    if (text == AppLocale.get(AppLocale.register)) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
            color: Colors.transparent, borderRadius: BorderRadius.circular(6)),
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.start,
          style: Theme.of(context)
              .textTheme
              .displayMedium!
              .copyWith(color: Colors.greenAccent.shade400),
        ),
      );
    }
    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.displayMedium,
    );
  }

  return Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      children: [
        buildHeader(context),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            itemCount: customer.c.doc!.length,
            itemBuilder: (context, index) {
              final cus = customer.c.doc![index];

              return Container(
                decoration: BoxDecoration(
                    color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
                    borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 25,
                    ),
                    SizedBox(
                        width: 150,
                        child: buildCell("${index + 1}", context: context)),
                    const SizedBox(
                      width: 130,
                    ),
                    SizedBox(
                        width: 200,
                        child: buildCell(cus.name, context: context)),
                    const SizedBox(
                      width: 130,
                    ),
                    SizedBox(
                        width: 200,
                        child: buildCell(cus.email, context: context)),
                    const SizedBox(
                      width: 130,
                    ),
                    SizedBox(
                        width: 200,
                        child: buildCell(cus.phone, context: context)),
                    const SizedBox(
                      width: 122,
                    ),
                    SizedBox(
                        width: 110,
                        child: buildCell(
                            cus.active == true
                                ? AppLocale.get(AppLocale.register)
                                : AppLocale.get(AppLocale.notRegister),
                            context: context)),
                    const SizedBox(
                      width: 90,
                    ),
                    // SizedBox(
                    //   width: 25,
                    //   child: InkWell(
                    //       onTapDown: (details) {
                    //         xx = details.globalPosition.dx;
                    //         yy = details.globalPosition.dy;
                    //       },
                    //       onTap: () {
                    //         showMenu(
                    //           context: context,
                    //           position:
                    //               RelativeRect.fromLTRB(xx, yy, w - xx, h - yy),
                    //           items: [
                    //             CheckedPopupMenuItem(
                    //               child: Text(
                    //                 "Delete",
                    //                 style: Theme.of(context)
                    //                     .textTheme
                    //                     .displayMedium,
                    //               ),
                    //               onTap: () {},
                    //             ),
                    //           ],
                    //         );
                    //       },
                    //       child: const Icon(Icons.more_vert)),
                    // ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
