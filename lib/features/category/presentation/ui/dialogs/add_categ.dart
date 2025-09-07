import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_state.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/all%20categ%20bloc/all_categ_bloc.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/widgets/pick_image_categ.dart';
import 'package:sweet_shop_a/main.dart';

void addCategoryWidget(BuildContext context) {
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
            width: 600,
            height: h,
            child: Form(
              key: addCategCubit.addCategForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const PickImageCateg(
                    isEdit: false,
                    image: null,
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
                          controller: addCategCubit.nameCategArCon,
                          style: myTextTheme.displaySmall,
                          onSaved: (value) {},
                          autovalidateMode: AutovalidateMode.onUserInteraction,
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
                        width: w / 6,
                        height: 50,
                        child: TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocale.get(AppLocale.empty);
                            }
                            return null;
                          },
                          controller: addCategCubit.nameCategEnCon,
                          style: myTextTheme.displaySmall,
                          onSaved: (value) {},
                          autovalidateMode: AutovalidateMode.onUserInteraction,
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
                          controller: addCategCubit.descCategArCon,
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
                        height: 50,
                        child: TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppLocale.get(AppLocale.empty);
                            }
                            return null;
                          },
                          controller: addCategCubit.descCategEnCon,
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
                        return ElevatedButton(
                            onPressed: () {
                              context
                                  .read<AddDeleteUpdateCubit>()
                                  .insertCategory(
                                      imageBytes: addCategCubit.webImageBytes,
                                      imgName: addCategCubit.imageName,
                                      name: {
                                    'ar': addCategCubit.nameCategArCon.text,
                                    'en': addCategCubit.nameCategEnCon.text
                                  },
                                      description: {
                                    'ar': addCategCubit.descCategArCon.text,
                                    'en': addCategCubit.descCategEnCon.text
                                  });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                "Add",
                                style: myTextTheme.displayMedium,
                              ),
                            ));
                      }

                      return ElevatedButton(
                          onPressed: () {
                            addCategCubit.insertCategory(
                                imageBytes: addCategCubit.webImageBytes,
                                imgName: addCategCubit.imageName,
                                name: {
                                  'ar': addCategCubit.nameCategArCon.text,
                                  'en': addCategCubit.nameCategEnCon.text
                                },
                                description: {
                                  'ar': addCategCubit.descCategArCon.text,
                                  'en': addCategCubit.descCategArCon.text
                                });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              "Add",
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
