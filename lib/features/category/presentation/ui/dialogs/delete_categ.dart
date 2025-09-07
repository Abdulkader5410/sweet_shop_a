import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_state.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/all%20categ%20bloc/all_categ_bloc.dart';
import 'package:sweet_shop_a/main.dart';

void deleteCategoryWidget(BuildContext context, String id) {
  TextTheme myTextTheme = Theme.of(context).textTheme;

  final addCategCubit = context.read<AddDeleteUpdateCubit>();

  showDialog(
    context: context,
    builder: (context) {
      return Directionality(
        textDirection: localization.currentLocale!.languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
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
                  BlocConsumer<AddDeleteUpdateCubit, AddDeleteUpdateState>(
                    listener: (context, state) {
                      if (state is AddDeleteUpdateSuccess) {
                        context.read<AllCategBloc>().add(GetAllCategEvent());
                        Navigator.pop(context);
                      } else {}
                    },
                    builder: (context, state) {
                      if (state is AddDeleteUpdateLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is AddDeleteUpdateSuccess) {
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
                                addCategCubit.deleteCategory(idC: id);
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
                                addCategCubit.deleteCategory(idC: id);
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
