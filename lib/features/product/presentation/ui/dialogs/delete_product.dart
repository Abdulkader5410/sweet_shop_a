import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/all%20categ%20bloc/all_categ_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_cubit.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_state.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_event.dart';
import 'package:sweet_shop_a/main.dart';

void deleteProductWidget(BuildContext context, String id, idCa) {
  TextTheme myTextTheme = Theme.of(context).textTheme;

  final addCategCubit = context.read<AddDeleteUpdateProductCubit>();

  showDialog(
    context: context,
    builder: (context) {
      isAr = localization.currentLocale!.languageCode == 'ar';

      return Directionality(
        textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          content: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            width: 300,
            height: 300,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    AppLocale.get(AppLocale.doYouSure),
                    style: myTextTheme.displayLarge,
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
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            //cancel
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.red,
                                child: Icon(
                                  Icons.close,
                                  color: lightColor,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 50,
                            ),
                            //confirm
                            InkWell(
                              onTap: () async {
                                addCategCubit.deleteProduct(idP: id);
                              },
                              child: const CircleAvatar(
                                radius: 30,
                                backgroundColor: primaryColor,
                                child: Icon(
                                  Icons.check,
                                  color: lightColor,
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            //cancel
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.red,
                                child: Icon(
                                  Icons.close,
                                  color: lightColor,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 50,
                            ),
                            //confirm
                            InkWell(
                              onTap: () async {
                                addCategCubit.deleteProduct(idP: id);
                              },
                              child: const CircleAvatar(
                                radius: 30,
                                backgroundColor: primaryColor,
                                child: Icon(
                                  Icons.check,
                                  color: lightColor,
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                    },
                  )
                ]),
          ),
        ),
      );
    },
  );
}
