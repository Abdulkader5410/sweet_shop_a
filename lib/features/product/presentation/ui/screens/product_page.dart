import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_event.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_state.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/dialogs/add_product.dart';
import 'package:sweet_shop_a/features/product/presentation/ui/widgets/loaded_prod.dart';
import 'package:sweet_shop_a/main.dart';









class ProductPage extends StatefulWidget {
  final String idCa;
  const ProductPage({super.key, required this.idCa});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String getFormateDate(DateTime date) {
    String towDigits(int n) => n.toString().padLeft(2, '0');
    return "${date.year}-${towDigits(date.month)}-${towDigits(date.day)}  |  ${towDigits(date.hour)}:${towDigits(date.minute)}:${towDigits(date.second)}";
  }

  @override
  Widget build(BuildContext context) {
    isAr = localization.currentLocale!.languageCode == 'ar';

    TextTheme myTextTheme = Theme.of(context).textTheme;
    context.read<AllProductBloc>().add(GetAllProductEvent(idC: widget.idCa));

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                AppLocale.get(AppLocale.products),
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
                          .read<AllProductBloc>()
                          .add(SearchProdEvent(word: value));
                      if (value.isEmpty) {
                        context
                            .read<AllProductBloc>()
                            .add(GetAllProductEvent(idC: widget.idCa));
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
                        hintText: AppLocale.get(AppLocale.searchingProd)),
                  )),
              IconButton(
                onPressed: () {
                  addProductWidget(context, widget.idCa);
                },
                icon: Icon(
                  Icons.add,
                  color: darkTheme ? lightColor : darkColor,
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<AllProductBloc, ProductState>(
          builder: (context, state) {
            if (state is LoadedAllProductState) {
              return LaodedProdWidget(
                  seaProdState: null,
                  allProdsState:
                      LoadedAllProductState(products: state.products),
                  idC: widget.idCa);
            } else if (state is SeaProdState) {
              return LaodedProdWidget(
                  seaProdState: SeaProdState(seaProds: state.seaProds),
                  allProdsState: null,
                  idC: widget.idCa);
            } else if (state is LoadingAllProductState) {
              return const Center(
                  child: CircularProgressIndicator(
                strokeWidth: 2,
              ));
            } else if (state is ErrorAllProductState) {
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
