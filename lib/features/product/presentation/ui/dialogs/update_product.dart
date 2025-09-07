
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_cubit.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_state.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_event.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/widgets/pick_image_product.dart';
import 'package:sweet_shop_a/main.dart';

void updateProductWidget(
  BuildContext context,
  String idPr,
  String idCa,
  String image,
  Map<String, dynamic> descreption,
  Map<String, dynamic> name,
) {
  TextTheme myTextTheme = Theme.of(context).textTheme;

  final addProductCubit = context.read<AddDeleteUpdateProductCubit>();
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
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PickImageProduct(
                    isEdit: true,
                    image: image,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: w / 6,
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
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorHeight: 15,
                          textAlignVertical: TextAlignVertical.bottom,
                          decoration: InputDecoration(
                              errorStyle: myTextTheme.displaySmall!
                                  .copyWith(color: Colors.red.shade700),
                              hintStyle: myTextTheme.displaySmall,
                              hintText: name['ar']),
                        ),
                      ),
                      SizedBox(
                        width: w / 6,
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
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          cursorHeight: 15,
                          textAlignVertical: TextAlignVertical.bottom,
                          decoration: InputDecoration(
                              errorStyle: myTextTheme.displaySmall!
                                  .copyWith(color: Colors.red.shade700),
                              hintStyle: myTextTheme.displaySmall,
                              hintText: name['en']),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: w / 6,
                        height: 50,
                        child: TextFormField(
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
                              hintText: descreption['ar']),
                        ),
                      ),
                      SizedBox(
                        width: w / 6,
                        height: 50,
                        child: TextFormField(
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
                              hintText: descreption['en']),
                        ),
                      ),
                    ],
                  ),
                  BlocConsumer<AddDeleteUpdateProductCubit, AddDeleteUpdateProductState>(
                    listener: (context, state) {
                      if (state is AddDeleteUpdateProductSuccess) {
                        context.read<AllProductBloc>().add(GetAllProductEvent(idC: idCa));
                        Navigator.pop(context);
                      } else {}
                    },
                    builder: (context, state) {
                      if (state is AddDeleteUpdateProductLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is AddDeleteUpdateProductSuccess) {
                        return ElevatedButton(
                            onPressed: () {
                              addProductCubit.updateProduct(
                                  idP: idPr,
                                  imageBytes: addProductCubit.webImageBytes,
                                  imgName: addProductCubit.imageName,
                                  name: {
                                    'ar': addProductCubit.nameProductArCon.text,
                                    'en': addProductCubit.nameProductEnCon.text
                                  },
                                  description: {
                                    'ar': addProductCubit.descProductArCon.text,
                                    'en': addProductCubit.descProductEnCon.text
                                  });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                "Update",
                                style: myTextTheme.displayMedium,
                              ),
                            ));
                      }

                      return ElevatedButton(
                          onPressed: () {
                            addProductCubit.updateProduct(
                                idP: addProductCubit.id,
                                imageBytes: addProductCubit.webImageBytes,
                                imgName: addProductCubit.imageName,
                                name: {
                                  'ar': addProductCubit.nameProductArCon.text,
                                  'en': addProductCubit.nameProductEnCon.text
                                },
                                description: {
                                  'ar': addProductCubit.descProductArCon.text,
                                  'en': addProductCubit.descProductArCon.text
                                });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              "Update",
                              style: myTextTheme.displayMedium,
                            ),
                          ));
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
