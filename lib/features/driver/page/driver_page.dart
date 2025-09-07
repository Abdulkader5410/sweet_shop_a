import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_cubit.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_state.dart';
import 'package:sweet_shop_a/main.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DriverPage extends StatefulWidget {
  const DriverPage({
    super.key,
  });

  @override
  State<DriverPage> createState() => _DriverPageState();
}

class _DriverPageState extends State<DriverPage> {
  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    return BlocProvider(
      create: (context) =>
          DriverCubit(DioConsumer(dio: Dio()))..getAllDrivers(),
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
                  AppLocale.get(AppLocale.driveres),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
          body: BlocBuilder<DriverCubit, DriverState>(
            builder: (context, state) {
              if (state is DriverLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is DriverLoaded) {
                return Container(
                    padding: const EdgeInsets.all(16),
                    width: w,
                    height: h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DriverWidget(context, state));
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

Widget DriverWidget(BuildContext context, DriverLoaded driver) {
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
            AppLocale.get(AppLocale.driverId),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        SizedBox(
          width: 200,
          child: Text(
            AppLocale.get(AppLocale.driverName),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        SizedBox(
          width: 200,
          child: Text(
            AppLocale.get(AppLocale.driverMobile),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        const SizedBox(
          width: 130,
        ),
        const SizedBox(
          width: 25,
        ),
      ],
    );
  }

  Widget buildCell(String text, {required BuildContext context}) {
    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      style: text.contains(" ")
          ? Theme.of(context).textTheme.displayLarge!.copyWith(fontSize: 25)
          : Theme.of(context).textTheme.displayMedium,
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
            itemCount: driver.d.doc!.length,
            itemBuilder: (context, index) {
              final dr = driver.d.doc![index];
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
                        child: buildCell(dr.name, context: context)),
                    const SizedBox(
                      width: 130,
                    ),
                    SizedBox(
                        width: 200,
                        child: buildCell(dr.phone, context: context)),
                    const SizedBox(
                      width: 130,
                    ),
                    const SizedBox(
                      width: 320,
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
