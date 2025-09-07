import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/all%20categ%20bloc/all_categ_bloc.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/dialogs/add_categ.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/widgets/loaded_categ.dart';
import 'package:sweet_shop_a/main.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({
    super.key,
  });

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    TextTheme myTextTheme = Theme.of(context).textTheme;
    context.read<AllCategBloc>().add(GetAllCategEvent());

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                AppLocale.get(AppLocale.categories),
                style: myTextTheme.titleSmall,
              ),
              SizedBox(
                  width: w / 1.2,
                  height: 40,
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    style: myTextTheme.displaySmall,
                    onSaved: (value) {},
                    onChanged: (value) {
                      context
                          .read<AllCategBloc>()
                          .add(SearchCategEvent(word: value));
                      if (value.isEmpty) {
                        context.read<AllCategBloc>().add(GetAllCategEvent());
                      }
                    },
                    cursorHeight: 15,
                    textAlignVertical: TextAlignVertical.bottom,
                    decoration: InputDecoration(
                        errorStyle: myTextTheme.displaySmall!
                            .copyWith(color: Colors.red),
                        hintStyle: myTextTheme.displaySmall,
                        iconColor: primaryColor,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.search,
                                color: primaryColor,
                              )),
                        ),
                        hintText: AppLocale.get(AppLocale.searchingCateg)),
                  )),
              IconButton(
                onPressed: () {
                  addCategoryWidget(context);
                },
                icon: Icon(
                  Icons.add,
                  color: darkTheme ? lightColor : darkColor,
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<AllCategBloc, CategState>(
          builder: (context, state) {
            if (state is LoadedAllCategState) {
              return LoadedCategWidget(
                  seaCategState: null,
                  allCategState: LoadedAllCategState(categs: state.categs));
            } else if (state is SeaCategState) {
              return LoadedCategWidget(
                  seaCategState: SeaCategState(seaCategs: state.seaCategs),
                  allCategState: null);
            } else if (state is LoadingAllCategState) {
              return const Center(
                  child: CircularProgressIndicator(
                strokeWidth: 2,
              ));
            } else if (state is ErrorAllCategState) {
              return Text(state.errMsg);
            } else {
              return const CircularProgressIndicator(strokeWidth: 2);
            }
          },
        ),
      ),
    );
  }
}
