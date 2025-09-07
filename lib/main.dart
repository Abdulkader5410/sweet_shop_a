import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_bloc.dart';
import 'package:sweet_shop_a/features/category/presentation/ui/screens/categroy_page.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_cubit.dart';
import 'package:sweet_shop_a/features/home/page/home_page.dart';
import 'package:sweet_shop_a/features/order/cubit/adds%20cubit/adds_cubit.dart';
import 'package:sweet_shop_a/features/order/page/orders_page.dart';
import 'package:sweet_shop_a/features/review/page/review_page.dart';
import 'package:sweet_shop_a/features/signin/pages/signin_page.dart';
import 'package:sweet_shop_a/get_it.dart' as get_it;
import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/app_language/app_locale.dart';
import 'core/app_theme/theme bloc/theme_bloc.dart';
import 'core/app_theme/theme bloc/theme_event.dart';
import 'core/app_theme/theme bloc/theme_state.dart';
import 'core/network/network_info.dart';
import 'features/category/presentation/bloc/all categ bloc/all_categ_bloc.dart';
import 'features/home/cubit/counters cubit/counters_cubit.dart';
import 'features/home/cubit/order week cubit/order_week_cubit.dart';
import 'features/home/cubit/top products cubit/top_products_cubit.dart';
import 'features/order/cubit/status cubit/status_cubit.dart';
import 'features/product/presentation/bloc/a d u p cubit/add_delete_update_product_cubit.dart';
import 'features/product/presentation/bloc/all product bloc/all_product_bloc.dart';
import 'features/product/presentation/bloc/checkbox cubit/checkbox_cubit.dart';
import 'features/product/presentation/bloc/product details bloc/product_details_bloc.dart';
import 'features/signin/cubit/signin cubit/signin_cubit.dart';

final emailRegExp =
    RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$', caseSensitive: false);
final FlutterLocalization localization = FlutterLocalization.instance;
late SharedPreferences sp;
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
dynamic w;
dynamic h;
bool darkTheme = false;
bool isAr = localization.currentLocale!.languageCode == 'ar';
late bool isEn;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await get_it.init();
  sp = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    localization.init(
      mapLocales: [
        MapLocale(
          'en',
          AppLocale.en,
          countryCode: 'US',
        ),
        MapLocale(
          'ar',
          AppLocale.ar,
          countryCode: 'DZ',
        ),
      ],
      initLanguageCode: 'ar',
    );
    localization.onTranslatedLanguage = _onTranslatedLanguage;
  }

  void _onTranslatedLanguage(Locale? locale) {
    setState(() {});
  }

  bool isCon = false;

  Future<void> isConnected() async {
    Networkinfo networkinfo =
        NetworkinfoImpl(netCheck: InternetConnectionChecker());
    if (await networkinfo.isConnected == true) {
      isCon = true;
    } else {
      isCon = false;
    }
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    w = MediaQuery.of(context).size.width;
    h = MediaQuery.of(context).size.height;

    // isConnected();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ThemeBloc()..add(GetCurrentThemeEvent()),
        ),
        BlocProvider(create: (context) => SigninCubit(DioConsumer(dio: Dio()))),
        BlocProvider(
            create: (context) => AllCategBloc(
                getAllCategUC: get_it.sl(), searchCategUC: get_it.sl())),
        BlocProvider(
            create: (context) => CategDetailsBloc(getOneCategeUC: get_it.sl())),
        BlocProvider(
            create: (context) => AllProductBloc(
                getAllProductUC: get_it.sl(), searchProdUC: get_it.sl())),
        BlocProvider(
            create: (context) => AddDeleteUpdateProductCubit(get_it.sl())),
        BlocProvider(
            create: (context) =>
                ProductDetailsBloc(getOneProductUC: get_it.sl())),
        BlocProvider(create: (context) => AddDeleteUpdateCubit(get_it.sl())),
        BlocProvider(create: (context) => OrderWeekCubit(get_it.sl())),
        BlocProvider(create: (context) => TopProductsCubit(get_it.sl())),
        BlocProvider(create: (context) => CountersCubit(get_it.sl())),
        BlocProvider(create: (context) => StatusCubit(get_it.sl())),
        BlocProvider(create: (context) => CheckboxLargeCubit()),
        BlocProvider(create: (context) => CheckboxMiddleCubit()),
        BlocProvider(create: (context) => CheckboxSmallCubit()),
        BlocProvider(create: (context) => DriverCubit(get_it.sl())),
        BlocProvider(
            create: (context) => CountersCubit(DioConsumer(dio: Dio()))),
        BlocProvider(create: (context) => AddsCubit(DioConsumer(dio: Dio()))),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(builder: (context, state) {
        if (state is LoadedThemeState) {
          return MaterialApp(
              navigatorKey: navigatorKey,
              supportedLocales: localization.supportedLocales,
              localizationsDelegates: localization.localizationsDelegates,
              debugShowCheckedModeBanner: false,
              theme: state.themeData,
              home: const SigninPage());
        } else {
          return const SizedBox.shrink();
        }
      }),
    );
  }
}
