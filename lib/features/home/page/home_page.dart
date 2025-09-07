import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/screens/categroy_page.dart';
import 'package:sweet_shop_a/features/customer/page/customer_page.dart';
import 'package:sweet_shop_a/features/driver/page/driver_page.dart';
import 'package:sweet_shop_a/features/home/cubit/counters%20cubit/counters_cubit.dart';
import 'package:sweet_shop_a/features/home/cubit/order%20week%20cubit/order_week_cubit.dart';
import 'package:sweet_shop_a/features/home/cubit/order%20week%20cubit/order_week_state.dart';
import 'package:sweet_shop_a/features/home/cubit/top%20products%20cubit/top_products_cubit.dart';
import 'package:sweet_shop_a/features/home/cubit/top%20products%20cubit/top_products_state.dart';
import 'package:sweet_shop_a/features/home/widget/box_total_widget.dart';
import 'package:sweet_shop_a/features/order/page/orders_page.dart';
import 'package:sweet_shop_a/features/review/page/review_page.dart';
import 'package:sweet_shop_a/main.dart';
import 'package:sweet_shop_a/core/app_theme/theme bloc/theme_bloc.dart';
import 'package:sweet_shop_a/core/app_theme/theme bloc/theme_event.dart';







class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> titels = [
    AppLocale.get(AppLocale.totalCustomers),
    AppLocale.get(AppLocale.totalProducts),
    AppLocale.get(AppLocale.totalOrders),
    AppLocale.get(AppLocale.totalCategories),
    AppLocale.get(AppLocale.totalDrivers),
    AppLocale.get(AppLocale.totalRenvues),
  ];

  List<Color> colors1 = [
    Colors.red,
    Colors.pink,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.blue,
  ];

  List<Color> colors2 = [
    Colors.red.shade800,
    Colors.pink.shade800,
    Colors.green.shade800,
    Colors.orange.shade800,
    Colors.purple.shade800,
    Colors.blue.shade800,
  ];

  void navigateToPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    context.read<CountersCubit>().totals();

    darkTheme = Theme.of(context).brightness == Brightness.dark;

    Future.delayed(const Duration(seconds: 1), () {
      context.read<OrderWeekCubit>().ordersWeek();
      context.read<TopProductsCubit>().topProducts();
    });

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: SizedBox(
          width: w,
          height: h,
          child: Row(children: [
            Container(
              decoration: BoxDecoration(
                  color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
                  borderRadius: BorderRadius.circular(8)),
              width: w / 9,
              height: h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppLocale.get(AppLocale.manage),
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                  if (localization
                                          .currentLocale!.languageCode ==
                                      'en') {
                                    localization.translate('ar');
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Center(
                                            child: Container(
                                                padding:
                                                    const EdgeInsets.all(20),
                                                decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? darkColor
                                                        : lightColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20)),
                                                width: 100,
                                                height: 100,
                                                child:
                                                    const CircularProgressIndicator(
                                                  color: primaryColor,
                                                )));
                                      },
                                    );
                                    setState(() {
                                      isEn = false;
                                    });

                                    Future.delayed(
                                      const Duration(seconds: 2),
                                      () {
                                        Navigator.pop(context);
                                      },
                                    );
                                  } else if (localization
                                          .currentLocale!.languageCode ==
                                      'ar') {
                                    localization.translate('en');
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Center(
                                            child: Container(
                                                padding:
                                                    const EdgeInsets.all(20),
                                                decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? darkColor
                                                        : lightColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20)),
                                                width: 100,
                                                height: 100,
                                                child:
                                                    const CircularProgressIndicator(
                                                  color: primaryColor,
                                                )));
                                      },
                                    );
                                    setState(() {
                                      isEn = true;
                                    });

                                    Future.delayed(
                                      const Duration(seconds: 2),
                                      () {
                                        Navigator.pop(context);
                                      },
                                    );
                                  }
                                },
                                icon: CircleAvatar(
                                  backgroundColor: darkTheme
                                      ? darkPrimaryColor
                                      : primaryColor.withOpacity(0.075),
                                  radius: 14,
                                  child: localization
                                              .currentLocale!.languageCode ==
                                          'en'
                                      ? Text(
                                          "EN",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(
                                                  fontWeight: FontWeight.w900),
                                        )
                                      : Text(
                                          "AR",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(
                                                  fontWeight: FontWeight.w900),
                                        ),
                                )),
                            IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return Center(
                                          child: Container(
                                              padding: const EdgeInsets.all(20),
                                              decoration: BoxDecoration(
                                                  color: darkTheme
                                                      ? darkPrimaryColor
                                                      : lightColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20)),
                                              width: 100,
                                              height: 100,
                                              child:
                                                  const CircularProgressIndicator(
                                                color: primaryColor,
                                              )));
                                    },
                                  );

                                  if (darkTheme) {
                                    context.read<ThemeBloc>().add(
                                        ChangeThemeEvent(
                                            myThemes: MyThemes.values[0]));
                                    setState(() {
                                      darkTheme = false;
                                    });
                                  } else {
                                    context.read<ThemeBloc>().add(
                                        ChangeThemeEvent(
                                            myThemes: MyThemes.values[1]));
                                    setState(() {
                                      darkTheme = true;
                                    });
                                  }

                                  Future.delayed(
                                    const Duration(seconds: 2),
                                    () {
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                                icon: darkTheme
                                    ? const Icon(
                                        Icons.light_mode_outlined,
                                        color: lightColor,
                                        size: 20,
                                      )
                                    : const Icon(
                                        Icons.dark_mode_outlined,
                                        color: darkColor,
                                        size: 20,
                                      )),
                          ],
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      navigateToPage(const CategoryPage());
                    },
                    child: Container(
                      width: w / 10,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Icon(Icons.category_outlined,
                              color: Colors.purpleAccent, size: 30,),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            AppLocale.get(AppLocale.categories),
                            style: Theme.of(context).textTheme.displayMedium,
                          )
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      navigateToPage(const OrderPage());
                    },
                    child: Container(
                      width: w / 10,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.access_time_rounded,
                            color: Colors.red,
                            size: 30,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            AppLocale.get(AppLocale.orders),
                            style: Theme.of(context).textTheme.displayMedium,
                          )
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      navigateToPage(const CustomerPage());
                    },
                    child: Container(
                      width: w / 10,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.person_2_outlined,
                            color: Colors.green,
                            size: 30,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            AppLocale.get(AppLocale.customers),
                            style: Theme.of(context).textTheme.displayMedium,
                          )
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      navigateToPage(const DriverPage());
                    },
                    child: Container(
                      width: w / 10,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.drive_eta_outlined,
                            color: Colors.blue,
                            size: 30,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            AppLocale.get(AppLocale.driveres),
                            style: Theme.of(context).textTheme.displayMedium,
                          )
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      navigateToPage(const ReviewsPage());
                    },
                    child: Container(
                      width: w / 10,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.reviews_outlined,
                            color: Colors.brown,
                            size: 30,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            AppLocale.get(AppLocale.reviews),
                            style: Theme.of(context).textTheme.displayMedium,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 20,
              height: h,
            ),
            Container(
              padding: const EdgeInsets.all(8),
              width: w / 1.165,
              height: h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocale.get(AppLocale.dashboard),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    child: BlocBuilder<CountersCubit, CountersState>(
                        builder: (context, state) {
                      if (state is CountersLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is Countersuccess) {
                        return Wrap(
                          spacing: 25,
                          runSpacing: 25,
                          children: [
                            ...List.generate(6, (countersIndex) {
                              return BoxTotalWidget(
                                  title: titels[countersIndex],
                                  color1: colors1[countersIndex],
                                  color2: colors2[countersIndex],
                                  val: countersIndex == 5
                                      ? state.counters[countersIndex]
                                          ['totalOrdersValue']
                                      : countersIndex == 3
                                          ? state.counters[countersIndex]
                                              ['results']
                                          : state.counters[countersIndex]
                                              ['totalUsers']);
                            })
                          ],
                        );
                      } else if (state is CountersFailure) {
                        return const Icon(Icons.error);
                      } else {
                        return const SizedBox.shrink();
                      }
                    }),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  SizedBox(
                    width: w / 1.165,
                    height: h / 1.36,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: darkTheme
                                  ? darkPrimaryColor
                                  : lightPrimaryColor),
                          width: (w / 1.8),
                          height: h / 1.36,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocale.get(AppLocale.countOrdersInThisWeek),
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                              const SizedBox(
                                height: 50,
                              ),

                              //orders chart
                              orderWeekChart(context),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 25,
                        ),

                        //top products chart
                        topProductsChart(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

Widget orderWeekChart(BuildContext contextOrder) {
  return SizedBox(
    width: (w / 1.75),
    height: h / 1.65,
    child: BlocBuilder<OrderWeekCubit, OrderWeekState>(
      builder: (context, state) {
        if (state is OrderWeekLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is OrderWeekFailure) {
          return const Center(
            child: Icon(Icons.refresh),
          );
        } else if (state is OrderWeekuccess) {
          return BarChart(
            curve: Curves.linear,
            duration: const Duration(seconds: 3),
            BarChartData(
              barTouchData: BarTouchData(
                enabled: false,
                touchTooltipData: BarTouchTooltipData(
                  getTooltipColor: (group) => Colors.transparent,
                  tooltipPadding: EdgeInsets.zero,
                  tooltipMargin: 8,
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    return BarTooltipItem(
                      rod.toY.round().toString(),
                      Theme.of(contextOrder).textTheme.titleSmall!,
                    );
                  },
                ),
              ),
              alignment: BarChartAlignment.spaceAround,
              borderData: FlBorderData(
                show: false,
              ),
              barGroups: [
                BarChartGroupData(
                    groupVertically: true,
                    x: 0,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[6]['count'],
                          color: Colors.green,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4)),
                    ]),
                BarChartGroupData(
                    groupVertically: true,
                    x: 1,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[5]['count'],
                          color: Colors.red,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4))
                    ]),
                BarChartGroupData(
                    groupVertically: true,
                    x: 2,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[4]['count'],
                          color: Colors.blue,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4))
                    ]),
                BarChartGroupData(
                    groupVertically: true,
                    x: 3,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[3]['count'],
                          color: Colors.yellow,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4))
                    ]),
                BarChartGroupData(
                    groupVertically: true,
                    x: 4,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[2]['count'],
                          color: Colors.pink,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4))
                    ]),
                BarChartGroupData(
                    groupVertically: true,
                    x: 5,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[1]['count'],
                          color: Colors.greenAccent,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4))
                    ]),
                BarChartGroupData(
                    groupVertically: true,
                    x: 6,
                    showingTooltipIndicators: [
                      0
                    ],
                    barRods: [
                      BarChartRodData(
                          toY: state.ow[0]['count'],
                          color: Colors.purple,
                          width: w / 75,
                          borderRadius: BorderRadius.circular(4))
                    ])
              ],
              gridData: const FlGridData(show: true),
              titlesData: FlTitlesData(
                rightTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                show: true,
                bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 0:
                              return Text(
                                "${state.ow[6]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            case 1:
                              return Text(
                                "${state.ow[5]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            case 2:
                              return Text(
                                "${state.ow[4]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            case 3:
                              return Text(
                                "${state.ow[3]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            case 4:
                              return Text(
                                "${state.ow[2]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            case 5:
                              return Text(
                                "${state.ow[1]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            case 6:
                              return Text(
                                "${state.ow[0]['date']}",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                            default:
                              return Text(
                                "0000-00-00",
                                style: Theme.of(context).textTheme.displaySmall,
                              );
                          }
                        })),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: false,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        "$value",
                        style: Theme.of(context).textTheme.displaySmall,
                      );
                    },
                    reservedSize: 40,
                  ),
                ),
              ),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    ),
  );
}

Widget topProductsChart() {
  List<Color> colors = [];

  void randomColor(int length) {
    for (int i = 0; i < 5; i++) {
      int x1 = Random.secure().nextInt(200) + 55;
      int x2 = Random.secure().nextInt(200) + 55;
      int x3 = Random.secure().nextInt(200) + 55;

      Color co = Color.fromARGB(255, x1, x2, x3);
      colors.add(co);
    }
  }

  return BlocBuilder<TopProductsCubit, TopProductsState>(
    builder: (context, state) {
      if (state is TopProductsLoading) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      } else if (state is TopProductsFailure) {
        return const Center(
          child: Icon(Icons.refresh),
        );
      } else if (state is TopProductsuccess) {
        List<dynamic> topProducts =
            state.tp.where((element) => (element['count'] >= 8)).toList();

        randomColor(topProducts.length);
        return Flexible(
          child: Container(
            padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: darkTheme ? darkPrimaryColor : lightPrimaryColor),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        AppLocale.get(AppLocale.mostProductOrdered),
                        textAlign: TextAlign.start,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: PieChart(
                      curve: Curves.linear,
                      duration: const Duration(milliseconds: 500),
                      PieChartData(
                          borderData: FlBorderData(show: false),
                          sectionsSpace: 5,
                          centerSpaceRadius: 75,
                          sections: [
                            ...List<PieChartSectionData>.generate(
                                topProducts.length, (index) {
                              return PieChartSectionData(
                                  radius: 25,
                                  showTitle: false,
                                  value: topProducts[index]['count'],
                                  color: colors[index]);
                            }),
                          ])),
                ),
                ...List<Widget>.generate(topProducts.length, (index) {
                  String fixed = "${topProducts[index]['name']}"
                      .toString()
                      .replaceAllMapped(
                          RegExp(r'(\w+):'), (match) => '"${match[1]}":');
                  fixed = fixed.replaceAll("'", '"');

                  Map<String, dynamic> mm = Map.of(json.decode(fixed));

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 15,
                              height: 15,
                              color: colors[index],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              localization.currentLocale!.languageCode == "ar"
                                  ? "${mm['ar']}"
                                  : "${mm['en']}",
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          ],
                        ),
                        Text(
                          "${topProducts[index]['count']}",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      } else {
        return const SizedBox.shrink();
      }
    },
  );
}
