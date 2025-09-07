import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_state.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/dialogs/delete_product.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/dialogs/update_product.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/widgets/product_item_widget.dart';
import 'package:sweet_shop_a/main.dart';

import '../../bloc/product details bloc/product_details_bloc.dart';
import '../../bloc/product details bloc/product_details_event.dart';
import '../../bloc/product details bloc/product_details_state.dart';

class LaodedProdWidget extends StatefulWidget {
  SeaProdState? seaProdState;
  LoadedAllProductState? allProdsState;
  String idC;
  LaodedProdWidget(
      {super.key,
      required this.seaProdState,
      required this.allProdsState,
      required this.idC});

  @override
  State<LaodedProdWidget> createState() => _LaodedProdWidgetState();
}

class _LaodedProdWidgetState extends State<LaodedProdWidget> {
  String getFormateDate(DateTime date) {
    String towDigits(int n) => n.toString().padLeft(2, '0');
    return "${date.year}-${towDigits(date.month)}-${towDigits(date.day)}  |  ${towDigits(date.hour)}:${towDigits(date.minute)}:${towDigits(date.second)}";
  }

  @override
  Widget build(BuildContext context) {
    TextTheme myTextTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      width: w,
      height: h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Flexible(
            child: Column(
              children: [
                Flexible(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            crossAxisCount: 5),
                    itemCount: widget.seaProdState == null
                        ? widget.allProdsState!.products.results
                        : widget.seaProdState!.seaProds.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          context
                              .read<ProductDetailsBloc>()
                              .add(GetProductDetailsEvent(
                                id: widget.seaProdState == null
                                    ? widget
                                        .allProdsState!.products.doc![index].id
                                    : widget.seaProdState!.seaProds[index]
                                        ['_id'],
                              ));
                        },
                        child: ProductItemWidget(
                            image: widget.seaProdState == null
                                ? widget
                                    .allProdsState!.products.doc![index].image
                                : widget.seaProdState!.seaProds[index]['image'],
                            name:
                                localization.currentLocale!.languageCode == 'ar'
                                    ? widget.seaProdState == null
                                        ? widget.allProdsState!.products
                                            .doc![index].name['ar']
                                        : widget.seaProdState!.seaProds[index]
                                            ['name']['ar']
                                    : widget.seaProdState == null
                                        ? widget.allProdsState!.products
                                            .doc![index].name['en']
                                        : widget.seaProdState!.seaProds[index]
                                            ['name']['en']),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            width: 50,
          ),

          // details of one Product
          BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
            builder: (context, state) {
              if (state is LoadedProductDetailsState) {
                context.read<AddDeleteUpdateCubit>().id = state.product.id;
                return Container(
                  width: w / 4,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        right: 0,
                        left: 0,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                          child: Image.network(
                            state.product.image,
                            width: w / 3,
                            height: h / 2.25,
                            fit: BoxFit.fill,
                            colorBlendMode: BlendMode.colorBurn,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        left: 0,
                        child: Container(
                          height: h / 2,
                          decoration: BoxDecoration(
                            color: darkTheme
                                ? darkPrimaryColor
                                : lightPrimaryColor,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(50),
                              topRight: Radius.circular(50),
                              bottomLeft: Radius.circular(50),
                              bottomRight: Radius.circular(50),
                            ),
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 30,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 32, vertical: 8),
                                      child: Text(
                                        localization.currentLocale!
                                                    .languageCode ==
                                                'ar'
                                            ? state.product.name['ar']
                                            : state.product.name['en'],
                                        textAlign: TextAlign.center,
                                        style: myTextTheme.displayLarge,
                                      ),
                                    ),
                                    SizedBox(
                                        width: 150,
                                        child: Row(
                                          children: [
                                            RatingBar.builder(
                                              tapOnlyMode: true,
                                              allowHalfRating: true,
                                              updateOnDrag: false,
                                              initialRating: double.parse(
                                                  "${state.product.ratingsAverage}"),
                                              itemSize: 20,
                                              itemBuilder: (context, index) {
                                                return const Icon(
                                                  Icons.star_rate_rounded,
                                                  size: 15,
                                                  color: Colors.amber,
                                                );
                                              },
                                              onRatingUpdate: (value) {},
                                            ),
                                            Text(
                                              "${state.product.ratingsAverage}",
                                              textAlign: TextAlign.center,
                                              style: myTextTheme.displayLarge,
                                            ),
                                          ],
                                        )),
                                  ],
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32, vertical: 8),
                                  child: Text(
                                    localization.currentLocale!.languageCode ==
                                            'ar'
                                        ? "${AppLocale.get(AppLocale.description)}  :  ${state.product.description['ar']}"
                                        : "${AppLocale.get(AppLocale.description)}  :  ${state.product.description['en']}",
                                    textAlign: TextAlign.center,
                                    style: myTextTheme.displayMedium,
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32, vertical: 8),
                                  child: Text(
                                    localization.currentLocale!.languageCode ==
                                            'ar'
                                        ? "${AppLocale.get(AppLocale.size)}  :  ${state.product.size[0]['weight']}"
                                        : "${AppLocale.get(AppLocale.size)}  :  ${state.product.size[0]['weight']}",
                                    textAlign: TextAlign.center,
                                    style: myTextTheme.displayMedium,
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32, vertical: 8),
                                  child: Text(
                                    localization.currentLocale!.languageCode ==
                                            'ar'
                                        ? "${AppLocale.get(AppLocale.price)}  :  ${state.product.size[0]['price']} ل.س"
                                        : "${AppLocale.get(AppLocale.price)}  :  ${state.product.size[0]['price']} SYP",
                                    textAlign: TextAlign.center,
                                    style: myTextTheme.displayMedium,
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32, vertical: 8),
                                  child: Text(
                                    localization.currentLocale!.languageCode ==
                                            'ar'
                                        ? "${AppLocale.get(AppLocale.flavor)}  :  ${state.product.flavor['ar']}"
                                        : "${AppLocale.get(AppLocale.flavor)}  :  ${state.product.flavor['en']}",
                                    textAlign: TextAlign.center,
                                    style: myTextTheme.displayMedium,
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32, vertical: 8),
                                  child: Text(
                                    "${AppLocale.get(AppLocale.dateInsertProduct)}  :   ${getFormateDate(DateTime.parse(state.product.createdAt))}",
                                    textAlign: TextAlign.center,
                                    style: myTextTheme.displayMedium,
                                  ),
                                ),
                                const SizedBox(
                                  height: 30,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: primaryColor,
                                        child: IconButton(
                                          onPressed: () {
                                            updateProductWidget(
                                                context,
                                                state.product.id,
                                                widget.idC,
                                                state.product.image,
                                                state.product.description,
                                                state.product.name);
                                          },
                                          icon: const Icon(
                                            Icons.edit,
                                            color: lightColor,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          deleteProductWidget(
                                              context,
                                              context
                                                  .read<AddDeleteUpdateCubit>()
                                                  .id!,
                                              widget.idC);
                                        },
                                        child: const CircleAvatar(
                                          backgroundColor: Colors.red,
                                          child: Icon(
                                            Icons.delete,
                                            color: lightColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is LoadingProductDetailsState) {
                return const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                );
              } else if (state is ErrorProductDetailsState) {
                return const SizedBox.shrink();
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
