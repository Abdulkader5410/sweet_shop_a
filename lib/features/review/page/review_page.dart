import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/review/reviews%20cubit/reviews_cubit.dart';
import 'package:sweet_shop_a/main.dart';

import '../reviews cubit/reviews_state.dart';

class ReviewsPage extends StatefulWidget {
  const ReviewsPage({
    super.key,
  });

  @override
  State<ReviewsPage> createState() => _ReviewsPagePageState();
}

class _ReviewsPagePageState extends State<ReviewsPage> {
  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    return BlocProvider(
      create: (context) =>
          ReviewsCubit(DioConsumer(dio: Dio()))..getAllReviews(),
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
                  AppLocale.get(AppLocale.review),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
          body: BlocBuilder<ReviewsCubit, ReviewState>(
            builder: (context, state) {
              if (state is ReviewLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is ReviewLoaded) {
                return Container(
                    padding: const EdgeInsets.all(16),
                    width: w,
                    height: h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: reviewsRowWidget(context, state));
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

Widget reviewsRowWidget(BuildContext context, ReviewLoaded reviews) {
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
            width: 90,
            child: Text(
              AppLocale.get(AppLocale.reviewId),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 100,
        ),
        SizedBox(
            width: 100,
            child: Text(
              AppLocale.get(AppLocale.productName),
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
              AppLocale.get(AppLocale.flavor),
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
              AppLocale.get(AppLocale.userName),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        const SizedBox(
          width: 25,
        ),
        SizedBox(
            width: 220,
            child: Text(
              AppLocale.get(AppLocale.customerMobile),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
        Expanded(
            child: Text(
          AppLocale.get(AppLocale.review),
          style:
              Theme.of(context).textTheme.displayLarge!.copyWith(fontSize: 17),
        )),
        SizedBox(
            width: 120,
            child: Text(
              AppLocale.get(AppLocale.rating),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(fontSize: 17),
            )),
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
        const SizedBox(height: 8),
        BlocBuilder<ReviewsCubit, ReviewState>(
          // listener: (context, state) {
          //   if (state is DeleteReviewsSuccess) {
          //     ShowSnakBar().MessageSnakBar(
          //         context: context, message: AppLocale.get(AppLocale.ok));
          //   } else if (state is DeleteReviewsFailure) {
          //     ShowSnakBar()
          //         .ErrorSnakBar(context: context, message: state.errMsg);
          //   }
          // },
          builder: (context, state) {
            return Expanded(
              child: ListView.builder(
                itemCount: reviews.r.doc!.length,
                itemBuilder: (context, index) {
                  final rat = reviews.r.doc![index];

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: darkTheme ? darkPrimaryColor : lightColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                          width: 25,
                        ),
                        SizedBox(
                            width: 40,
                            height: 40,
                            child: CircleAvatar(
                              backgroundColor: lightColor.withOpacity(0.2),
                              radius: 15,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: Image.network(
                                  "${rat.prod['image']}",
                                ),
                              ),
                            )),
                        const SizedBox(
                          width: 40,
                        ),
                        SizedBox(
                            width: 120,
                            child: buildCell(
                                isAr
                                    ? rat.prod['name']['ar']
                                    : rat.prod['name']['en'],
                                isStatus: false,
                                context: context)),
                        const SizedBox(
                          width: 45,
                        ),
                        SizedBox(
                            width: 100,
                            child: buildCell(
                                isStatus: false,
                                isAr
                                    ? rat.prod['flavor']['ar'].toString()
                                    : rat.prod['flavor']['en'].toString(),
                                context: context)),
                        const SizedBox(
                          width: 65,
                        ),
                        SizedBox(
                            width: 100,
                            child: buildCell(rat.user['name'].toString(),
                                isStatus: false, context: context)),
                        const SizedBox(
                          width: 25,
                        ),
                        SizedBox(
                            width: 150,
                            child: buildCell(
                                isStatus: false,
                                rat.user['phone'].toString(),
                                context: context)),
                        const SizedBox(
                          width: 70,
                        ),
                        Expanded(
                            child: buildCell(rat.review,
                                isStatus: false, context: context)),

                        SizedBox(
                            width: 200,
                            child: RatingBar.builder(
                              allowHalfRating: true,
                              updateOnDrag: false,
                              initialRating: double.parse("${rat.rating}"),
                              itemSize: 20,
                              itemBuilder: (context, index) {
                                return const Icon(
                                  Icons.star_rate_rounded,
                                  size: 15,
                                  color: Colors.amber,
                                );
                              },
                              onRatingUpdate: (value) {},
                            )),

                        SizedBox(
                            width: 120,
                            child: buildCell(rat.rating.toString(),
                                isStatus: false, context: context)),

                        // InkWell(
                        //   onTapDown: (details) {
                        //     xx = details.globalPosition.dx;
                        //     yy = details.globalPosition.dy;
                        //   },
                        //   // onTap: () {
                        //   //   showMenu(
                        //   //     context: context,
                        //   //     surfaceTintColor:
                        //   //         darkTheme ? darkPrimaryColor : lightColor,
                        //   //     color: darkTheme ? darkPrimaryColor : lightColor,
                        //   //     position:
                        //   //         RelativeRect.fromLTRB(xx, yy, w - xx, h - yy),
                        //   //     items: r.withDelivery
                        //   //         ? [
                        //   //             CheckedPopupMenuItem(
                        //   //               child: Text(
                        //   //                 localization.currentLocale!
                        //   //                             .languageCode ==
                        //   //                         "ar"
                        //   //                     ? "تحضير"
                        //   //                     : "Preparation",
                        //   //                 style: Theme.of(context)
                        //   //                     .textTheme
                        //   //                     .displayMedium!
                        //   //                     .copyWith(
                        //   //                         color: Colors.red
                        //   //                             .withOpacity(0.8)),
                        //   //               ),
                        //   //               onTap: () {
                        //   //                 context
                        //   //                     .read<StatusCubit>()
                        //   //                     .updateStatus(
                        //   //                         r.idReviews,
                        //   //                         "تحضير",
                        //   //                         "Preparation",
                        //   //                         index);
                        //   //                 context.read<StatusCubit>().updated =
                        //   //                     true;
                        //   //                 context.read<StatusCubit>().ind =
                        //   //                     index;
                        //   //               },
                        //   //             ),
                        //   //             CheckedPopupMenuItem(
                        //   //               child: Text(
                        //   //                 localization.currentLocale!
                        //   //                             .languageCode ==
                        //   //                         "ar"
                        //   //                     ? "توصيل"
                        //   //                     : "Delivery",
                        //   //                 style: Theme.of(context)
                        //   //                     .textTheme
                        //   //                     .displayMedium!
                        //   //                     .copyWith(
                        //   //                         color: Colors.blue
                        //   //                             .withOpacity(0.8)),
                        //   //               ),
                        //   //               onTap: () {
                        //   //                 context
                        //   //                     .read<StatusCubit>()
                        //   //                     .updateStatus(r.idReviews,
                        //   //                         "توصيل", "Delivery", index);
                        //   //                 context.read<StatusCubit>().updated =
                        //   //                     true;
                        //   //                 context.read<StatusCubit>().ind =
                        //   //                     index;
                        //   //               },
                        //   //             ),
                        //   //             CheckedPopupMenuItem(
                        //   //               child: Text(
                        //   //                 localization.currentLocale!
                        //   //                             .languageCode ==
                        //   //                         "ar"
                        //   //                     ? "مكتمل"
                        //   //                     : "Completed",
                        //   //                 style: Theme.of(context)
                        //   //                     .textTheme
                        //   //                     .displayMedium!
                        //   //                     .copyWith(
                        //   //                         color: Colors.green
                        //   //                             .withOpacity(0.8)),
                        //   //               ),
                        //   //               onTap: () {
                        //   //                 context
                        //   //                     .read<StatusCubit>()
                        //   //                     .updateStatus(r.idReviews,
                        //   //                         "مكتمل", "Completed", index);
                        //   //                 context.read<StatusCubit>().updated =
                        //   //                     true;
                        //   //                 context.read<StatusCubit>().ind =
                        //   //                     index;
                        //   //               },
                        //   //             ),
                        //   //           ]
                        //   //         : [
                        //   //             CheckedPopupMenuItem(
                        //   //               child: Text(
                        //   //                 localization.currentLocale!
                        //   //                             .languageCode ==
                        //   //                         "ar"
                        //   //                     ? "تحضير"
                        //   //                     : "Preparation",
                        //   //                 style: Theme.of(context)
                        //   //                     .textTheme
                        //   //                     .displayMedium!
                        //   //                     .copyWith(
                        //   //                         color: Colors.red
                        //   //                             .withOpacity(0.8)),
                        //   //               ),
                        //   //               onTap: () {
                        //   //                 context
                        //   //                     .read<StatusCubit>()
                        //   //                     .updateStatus(
                        //   //                         r.idReviews,
                        //   //                         "تحضير",
                        //   //                         "Preparation",
                        //   //                         index);
                        //   //                 context.read<StatusCubit>().updated =
                        //   //                     true;
                        //   //                 context.read<StatusCubit>().ind =
                        //   //                     index;
                        //   //               },
                        //   //             ),
                        //   //             CheckedPopupMenuItem(
                        //   //               child: Text(
                        //   //                 localization.currentLocale!
                        //   //                             .languageCode ==
                        //   //                         "ar"
                        //   //                     ? "مكتمل"
                        //   //                     : "Completed",
                        //   //                 style: Theme.of(context)
                        //   //                     .textTheme
                        //   //                     .displayMedium!
                        //   //                     .copyWith(
                        //   //                         color: Colors.green
                        //   //                             .withOpacity(0.8)),
                        //   //               ),
                        //   //               onTap: () {
                        //   //                 context
                        //   //                     .read<StatusCubit>()
                        //   //                     .updateStatus(r.idReviews,
                        //   //                         "مكتمل", "Completed", index);
                        //   //                 context.read<StatusCubit>().updated =
                        //   //                     true;
                        //   //                 context.read<StatusCubit>().ind =
                        //   //                     index;
                        //   //               },
                        //   //             ),
                        //   //           ],
                        //   //   );
                        //   // },
                        //   child: BlocBuilder<StatusCubit, StatusState>(
                        //     buildWhen: (previous, current) =>
                        //         index == context.read<StatusCubit>().ind,
                        //     builder: (context, state) {
                        //       if (index == context.read<StatusCubit>().ind) {
                        //         log("ok");
                        //         if (state is StatusLoading) {
                        //           return const Center(
                        //             child: CircularProgressIndicator(),
                        //           );
                        //         } else if (state is StatusLoaded) {
                        //           return SizedBox(
                        //               width: 120,
                        //               child: buildCell(
                        //                   isStatus: true,
                        //                   localization.currentLocale!
                        //                               .languageCode ==
                        //                           'ar'
                        //                       ? context
                        //                               .read<StatusCubit>()
                        //                               .updated
                        //                           ? "${state.o.doc.status['ar']}"
                        //                           : "${r.status['ar']}"
                        //                       : context
                        //                               .read<StatusCubit>()
                        //                               .updated
                        //                           ? "${state.o.doc.status['en']}"
                        //                           : "${r.status['en']}",
                        //                   context: context));
                        //         } else {
                        //           log("no");

                        //           return SizedBox(
                        //               width: 120,
                        //               child: buildCell(
                        //                   isStatus: true,
                        //                   localization.currentLocale!
                        //                               .languageCode ==
                        //                           'ar'
                        //                       ? "${r.status['ar']}"
                        //                       : "${r.status['en']}",
                        //                   context: context));
                        //         }
                        //       } else {
                        //         return SizedBox(
                        //             width: 120,
                        //             child: buildCell(
                        //                 isStatus: true,
                        //                 localization.currentLocale!
                        //                             .languageCode ==
                        //                         'ar'
                        //                     ? "${r.status['ar']}"
                        //                     : "${r.status['en']}",
                        //                 context: context));
                        //       }
                        //     },
                        //   ),
                        // ),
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
