import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/all%20categ%20bloc/all_categ_bloc.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_bloc.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_event.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_state.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/dialogs/delete_categ.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/dialogs/update_categ.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/widgets/categ_item_widget.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/screens/product_page.dart';
import 'package:sweet_shop_a/main.dart';

class LoadedCategWidget extends StatelessWidget {
  SeaCategState? seaCategState;
  LoadedAllCategState? allCategState;
  LoadedCategWidget(
      {super.key, required this.seaCategState, required this.allCategState});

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
                    itemCount: seaCategState == null
                        ? allCategState!.categs.results
                        : seaCategState!.seaCategs.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          context
                              .read<CategDetailsBloc>()
                              .add(GetCategDetailsEvent(
                                id: seaCategState == null
                                    ? allCategState!.categs.doc![index].id
                                    : seaCategState!.seaCategs[index]['_id'],
                              ));
                        },
                        child: CategItemWidget(
                            image: seaCategState == null
                                ? allCategState!.categs.doc![index].image
                                : seaCategState!.seaCategs[index]['image'],
                            name:
                                localization.currentLocale!.languageCode == 'ar'
                                    ? seaCategState == null
                                        ? allCategState!
                                            .categs.doc![index].name['ar']
                                        : seaCategState!.seaCategs[index]
                                            ['name']['ar']
                                    : seaCategState == null
                                        ? allCategState!
                                            .categs.doc![index].name['en']
                                        : seaCategState!.seaCategs[index]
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

          // details of one category
          CategDetailsWidget(myTextTheme: myTextTheme),
        ],
      ),
    );
  }
}

class CategDetailsWidget extends StatelessWidget {
  const CategDetailsWidget({
    super.key,
    required this.myTextTheme,
  });

  final TextTheme myTextTheme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategDetailsBloc, CategDetailsState>(
      builder: (context, state) {
        if (state is LoadedCategDetailsState) {
          context.read<AddDeleteUpdateCubit>().id = state.categ.id;
          return Container(
            width: w / 4,
            decoration: BoxDecoration(
              color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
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
                      state.categ.image,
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
                      color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 8),
                          child: Text(
                            localization.currentLocale!.languageCode == 'ar'
                                ? state.categ.name['ar']
                                : state.categ.name['en'],
                            textAlign: TextAlign.center,
                            style: myTextTheme.displayMedium,
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 8),
                          child: Text(
                            localization.currentLocale!.languageCode == 'ar'
                                ? state.categ.descreption['ar']
                                : state.categ.descreption['en'],
                            textAlign: TextAlign.center,
                            style: myTextTheme.displayMedium,
                          ),
                        ),
                        const SizedBox(
                          height: 60,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              CircleAvatar(
                                backgroundColor: primaryColor,
                                child: IconButton(
                                  onPressed: () {
                                    updateCategoryWidget(
                                        context,
                                        state.categ.id,
                                        state.categ.image,
                                        state.categ.descreption,
                                        state.categ.name);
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
                                  deleteCategoryWidget(context,
                                      context.read<AddDeleteUpdateCubit>().id!);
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
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: darkTheme ? darkPrimaryColor : lightPrimaryColor,
                            border: Border(
                                top: BorderSide(
                                    width: 5,
                                    color: darkTheme ? darkColor : greyColor)),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          height: 75,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          ProductPage(idCa: state.categ.id)));
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(AppLocale.get(AppLocale.viewAllProducts),
                                    style: myTextTheme.displayMedium),
                                Icon(
                                  Icons.arrow_right_alt_rounded,
                                  color: darkTheme ? lightColor : darkColor,
                                  size: 30,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        } else if (state is LoadingCategDetailsState) {
          return const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          );
        } else if (state is ErrorCategDetailsState) {
          return const SizedBox.shrink();
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
