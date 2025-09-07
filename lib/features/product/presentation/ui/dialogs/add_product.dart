import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/core/utilities/snakBar.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_cubit.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_state.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_event.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/checkbox%20cubit/checkbox_cubit.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/widgets/pick_image_product.dart';
import 'package:sweet_shop_a/main.dart';

void addProductWidget(BuildContext context, String idCa) {
  TextTheme myTextTheme = Theme.of(context).textTheme;

  final addProductCubit = context.read<AddDeleteUpdateProductCubit>();
  final checkboxLargeCubit = context.read<CheckboxLargeCubit>();
  final checkboxMiddleCubit = context.read<CheckboxMiddleCubit>();
  final checkboxSmallCubit = context.read<CheckboxSmallCubit>();
  late bool isLarge = false, isMid = false, isSmall = false;

  showDialog(
    context: context,
    builder: (context) {
          isAr = localization.currentLocale!.languageCode == 'ar';

      return Directionality(
        textDirection: isAr
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: AlertDialog(
          content: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            width: 600,
            height: h,
            child: Form(
              key: addProductCubit.addProductForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const PickImageProduct(
                        isEdit: false,
                        image: null,
                      ),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: w / 10,
                                height: 50,
                                child: TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppLocale.get(AppLocale.empty);
                                    }
                                    return null;
                                  },
                                  controller: addProductCubit.nameProductArCon,
                                  style: myTextTheme.displaySmall,
                                  onSaved: (value) {},
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  cursorHeight: 15,
                                  textAlignVertical: TextAlignVertical.bottom,
                                  decoration: InputDecoration(
                                      errorStyle: myTextTheme.displaySmall!
                                          .copyWith(color: Colors.red.shade700),
                                      hintStyle: myTextTheme.displaySmall,
                                      hintText: AppLocale.ar['name']),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                width: w / 10,
                                height: 50,
                                child: TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppLocale.get(AppLocale.empty);
                                    }
                                    return null;
                                  },
                                  controller: addProductCubit.nameProductEnCon,
                                  style: myTextTheme.displaySmall,
                                  onSaved: (value) {},
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  cursorHeight: 15,
                                  textAlignVertical: TextAlignVertical.bottom,
                                  decoration: InputDecoration(
                                      errorStyle: myTextTheme.displaySmall!
                                          .copyWith(color: Colors.red.shade700),
                                      hintStyle: myTextTheme.displaySmall,
                                      hintText: AppLocale.en['name']),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: w / 10,
                                height: 50,
                                child: TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppLocale.get(AppLocale.empty);
                                    }
                                    return null;
                                  },
                                  controller:
                                      addProductCubit.flavorProductArCon,
                                  style: myTextTheme.displaySmall,
                                  onSaved: (value) {},
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  cursorHeight: 15,
                                  textAlignVertical: TextAlignVertical.bottom,
                                  decoration: InputDecoration(
                                      errorStyle: myTextTheme.displaySmall!
                                          .copyWith(color: Colors.red.shade700),
                                      hintStyle: myTextTheme.displaySmall,
                                      hintText: AppLocale.ar['flavor']),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                width: w / 10,
                                height: 50,
                                child: TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return AppLocale.get(AppLocale.empty);
                                    }
                                    return null;
                                  },
                                  controller:
                                      addProductCubit.flavorProductEnCon,
                                  style: myTextTheme.displaySmall,
                                  onSaved: (value) {},
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  cursorHeight: 15,
                                  textAlignVertical: TextAlignVertical.bottom,
                                  decoration: InputDecoration(
                                      errorStyle: myTextTheme.displaySmall!
                                          .copyWith(color: Colors.red.shade700),
                                      hintStyle: myTextTheme.displaySmall,
                                      hintText: AppLocale.en['flavor']),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: w / 6,
                        child: TextFormField(
                          minLines: 5,
                          maxLines: 5,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocale.get(AppLocale.empty);
                            }
                            return null;
                          },
                          controller: addProductCubit.descProductArCon,
                          style: myTextTheme.displaySmall,
                          onSaved: (value) {},
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorHeight: 15,
                          textAlignVertical: TextAlignVertical.bottom,
                          decoration: InputDecoration(
                              errorStyle: myTextTheme.displaySmall!
                                  .copyWith(color: Colors.red.shade700),
                              hintStyle: myTextTheme.displaySmall,
                              hintText: AppLocale.ar['description']),
                        ),
                      ),
                      SizedBox(
                        width: w / 6,
                        child: TextFormField(
                          minLines: 5,
                          maxLines: 5,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocale.get(AppLocale.empty);
                            }
                            return null;
                          },
                          controller: addProductCubit.descProductEnCon,
                          style: myTextTheme.displaySmall,
                          onSaved: (value) {},
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorHeight: 15,
                          textAlignVertical: TextAlignVertical.bottom,
                          decoration: InputDecoration(
                              errorStyle: myTextTheme.displaySmall!
                                  .copyWith(color: Colors.red.shade700),
                              hintStyle: myTextTheme.displaySmall,
                              hintText: AppLocale.en['description']),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color:
                                    darkTheme ? darkPrimaryColor : lightColor,
                                borderRadius: BorderRadius.circular(12)),
                            height: 200,
                            width: 175,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    BlocBuilder<CheckboxLargeCubit, bool>(
                                      builder: (context, state) {
                                        isLarge = state;

                                        return Checkbox(
                                          value: state,
                                          onChanged: (value) {
                                            checkboxLargeCubit.toggle();

                                            checkboxMiddleCubit.setFalse();
                                            checkboxSmallCubit.setFalse();
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                Text(
                                  "Large",
                                  style: myTextTheme.displayMedium,
                                ),
                                Text(
                                  "كبير",
                                  style: myTextTheme.displayMedium,
                                ),
                                SizedBox(
                                  width: w / 15,
                                  height: 35,
                                  child: TextFormField(
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocale.get(AppLocale.empty);
                                      }
                                      return null;
                                    },
                                    controller: addProductCubit.priceLargeCon,
                                    style: myTextTheme.displaySmall,
                                    onSaved: (value) {},
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    cursorHeight: 15,
                                    textAlignVertical: TextAlignVertical.bottom,
                                    decoration: InputDecoration(
                                        errorStyle: myTextTheme.displaySmall!
                                            .copyWith(
                                                color: Colors.red.shade700),
                                        hintStyle: myTextTheme.displaySmall,
                                        hintText: AppLocale.en['price']),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color:
                                    darkTheme ? darkPrimaryColor : lightColor,
                                borderRadius: BorderRadius.circular(12)),
                            height: 200,
                            width: 175,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    BlocBuilder<CheckboxMiddleCubit, bool>(
                                      builder: (context, state) {
                                        isMid = state;

                                        return Checkbox(
                                          value: state,
                                          onChanged: (value) {
                                            checkboxMiddleCubit.toggle();

                                            checkboxLargeCubit.setFalse();
                                            checkboxSmallCubit.setFalse();
                                            log("AFTER SATETE BOX $state");
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                Text(
                                  "Middle",
                                  style: myTextTheme.displayMedium,
                                ),
                                Text(
                                  "وسط",
                                  style: myTextTheme.displayMedium,
                                ),
                                SizedBox(
                                  width: w / 15,
                                  height: 35,
                                  child: TextFormField(
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocale.get(AppLocale.empty);
                                      }
                                      return null;
                                    },
                                    controller: addProductCubit.priceMiddleCon,
                                    style: myTextTheme.displaySmall,
                                    onSaved: (value) {},
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    cursorHeight: 15,
                                    textAlignVertical: TextAlignVertical.bottom,
                                    decoration: InputDecoration(
                                        errorStyle: myTextTheme.displaySmall!
                                            .copyWith(
                                                color: Colors.red.shade700),
                                        hintStyle: myTextTheme.displaySmall,
                                        hintText: AppLocale.en['price']),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color:
                                    darkTheme ? darkPrimaryColor : lightColor,
                                borderRadius: BorderRadius.circular(12)),
                            height: 200,
                            width: 175,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    BlocBuilder<CheckboxSmallCubit, bool>(
                                      builder: (context, state) {
                                        isSmall = state;

                                        return Checkbox(
                                          value: state,
                                          onChanged: (value) {
                                            checkboxSmallCubit.toggle();

                                            checkboxMiddleCubit.setFalse();
                                            checkboxLargeCubit.setFalse();
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                Text(
                                  "Small",
                                  style: myTextTheme.displayMedium,
                                ),
                                Text(
                                  "صغير",
                                  style: myTextTheme.displayMedium,
                                ),
                                SizedBox(
                                  width: w / 15,
                                  height: 35,
                                  child: TextFormField(
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return AppLocale.get(AppLocale.empty);
                                      }
                                      return null;
                                    },
                                    controller: addProductCubit.priceSmallCon,
                                    style: myTextTheme.displaySmall,
                                    onSaved: (value) {},
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    cursorHeight: 15,
                                    textAlignVertical: TextAlignVertical.bottom,
                                    decoration: InputDecoration(
                                        errorStyle: myTextTheme.displaySmall!
                                            .copyWith(
                                                color: Colors.red.shade700),
                                        hintStyle: myTextTheme.displaySmall,
                                        hintText: AppLocale.en['price']),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  BlocConsumer<AddDeleteUpdateProductCubit,
                      AddDeleteUpdateProductState>(
                    listener: (context, state) {
                      if (state is AddDeleteUpdateProductSuccess) {
                        context
                            .read<AllProductBloc>()
                            .add(GetAllProductEvent(idC: idCa));
                        Navigator.pop(context);
                      } else {}
                    },
                    builder: (context, state) {
                      if (state is AddDeleteUpdateProductLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is AddDeleteUpdateProductSuccess) {
                        return SizedBox(
                          width: 175,
                          child: ElevatedButton(
                              onPressed: () {
                                if (checkboxLargeCubit.state == false &&
                                    checkboxMiddleCubit.state == false &&
                                    checkboxSmallCubit.state == false) {
                                  ShowSnakBar().ErrorSnakBar(
                                      context: context,
                                      message: AppLocale.get(AppLocale.empty));
                                } else {
                                  log("isLarge $isLarge");
                                  log("isMid $isMid");
                                  log("isSmall $isSmall");

                                  addProductCubit.insertProduct(
                                      imageBytes: addProductCubit.webImageBytes,
                                      imgName: addProductCubit.imageName,
                                      name: {
                                        'ar': addProductCubit
                                            .nameProductArCon.text,
                                        'en': addProductCubit
                                            .nameProductEnCon.text
                                      },
                                      description: {
                                        'ar': addProductCubit
                                            .descProductArCon.text,
                                        'en': addProductCubit
                                            .descProductEnCon.text
                                      },
                                      flavor: {
                                        'ar': addProductCubit
                                            .flavorProductArCon.text,
                                        'en': addProductCubit
                                            .flavorProductEnCon.text
                                      },
                                      idCateg: idCa,
                                      size: [
                                        isLarge
                                            ? {
                                                'ar': 'كبير',
                                                'en': 'large',
                                                'price': addProductCubit
                                                    .priceLargeCon.text
                                              }
                                            : isMid
                                                ? {
                                                    'ar': 'وسط',
                                                    'en': 'medium',
                                                    'price': addProductCubit
                                                        .priceMiddleCon.text
                                                  }
                                                : isSmall
                                                    ? {
                                                        'ar': 'صغير',
                                                        'en': 'small',
                                                        'price': addProductCubit
                                                            .priceSmallCon.text
                                                      }
                                                    : {}
                                      ]);
                                }
                              },
                              child: Text(
                                "Add",
                                style: myTextTheme.displayMedium,
                              )),
                        );
                      }

                      return SizedBox(
                        width: 175,
                        child: ElevatedButton(
                            onPressed: () {
                              if (checkboxLargeCubit.state == false &&
                                  checkboxMiddleCubit.state == false &&
                                  checkboxSmallCubit.state == false) {
                                ShowSnakBar().ErrorSnakBar(
                                    context: context,
                                    message: AppLocale.get(AppLocale.empty));
                              } else {
                                log("isLarge $isLarge");
                                log("isMid $isMid");
                                log("isSmall $isSmall");
                                addProductCubit.insertProduct(
                                    imageBytes: addProductCubit.webImageBytes,
                                    imgName: addProductCubit.imageName,
                                    name: {
                                      'ar':
                                          addProductCubit.nameProductArCon.text,
                                      'en':
                                          addProductCubit.nameProductEnCon.text
                                    },
                                    description: {
                                      'ar':
                                          addProductCubit.descProductArCon.text,
                                      'en':
                                          addProductCubit.descProductEnCon.text
                                    },
                                    flavor: {
                                      'ar': addProductCubit
                                          .flavorProductArCon.text,
                                      'en': addProductCubit
                                          .flavorProductEnCon.text
                                    },
                                    idCateg: idCa,
                                    size: [
                                      isLarge
                                          ? {
                                              'ar': 'كبير',
                                              'en': 'large',
                                              'price': addProductCubit
                                                  .priceLargeCon.text
                                            }
                                          : isMid
                                              ? {
                                                  'ar': 'وسط',
                                                  'en': 'medium',
                                                  'price': addProductCubit
                                                      .priceMiddleCon.text
                                                }
                                              : isSmall
                                                  ? {
                                                      'ar': 'صغير',
                                                      'en': 'small',
                                                      'price': addProductCubit
                                                          .priceSmallCon.text
                                                    }
                                                  : {}
                                    ]);
                              }
                            },
                            child: Text(
                              "Add",
                              style: myTextTheme.displayMedium,
                            )),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
