import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/features/category/data/data_repo/categ_data_repo.dart';
import 'package:sweet_shop_a/features/category/data/data_source/categ_remote_data_source.dart';
import 'package:sweet_shop_a/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/get_all_categ_usecase.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/get_one_categ_usecase.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/get_top_prod_usecase.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/search_categ_usecase.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/all%20categ%20bloc/all_categ_bloc.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_bloc.dart';
import 'package:sweet_shop_a/features/product/data/data_repo/product_data_repo.dart';
import 'package:sweet_shop_a/features/product/data/data_source/product_remote_data_source.dart';
import 'package:sweet_shop_a/features/product/domain/dom_repo/product_dom_repo.dart';
import 'package:sweet_shop_a/features/product/domain/usecase/get_all_product_usecase.dart';
import 'package:sweet_shop_a/features/product/domain/usecase/get_one_product_usecase.dart';
import 'package:sweet_shop_a/features/product/domain/usecase/search_prod_usecase.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_cubit.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_bloc.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/product%20details%20bloc/product_details_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // bloc

  // sl.registerFactory(() => SignupCubit(sl()));
  sl.registerFactory(() => AddDeleteUpdateCubit(sl()));
  sl.registerFactory(() => AllCategBloc(getAllCategUC: sl(),searchCategUC: sl()));
  sl.registerFactory(() => CategDetailsBloc(getOneCategeUC: sl()));
  sl.registerFactory(() => AllProductBloc(getAllProductUC: sl(),searchProdUC: sl()), );
  sl.registerFactory(() => ProductDetailsBloc(getOneProductUC: sl()));
  sl.registerFactory(() => AddDeleteUpdateProductCubit(sl()));
  // sl.registerFactory(() => ProdBloc(getAllProUC: sl(), getProdDetailsUC: sl()));
  // sl.registerFactory(() => TopProdBloc(getTopProductsUC: sl()));
  // sl.registerFactory(() => OrderBloc(getAllOrdersUC: sl()));
  // sl.registerFactory(() => ProductsBloc(getproductsUC: sl()));
  // sl.registerFactory(() => SignUpBloc(signUpUserUC: sl()));
  // sl.registerFactory(() => ProDetailsBloc(getProDetailsUC: sl()));

//usecase

  // sl.registerFactory(() => SignUpUserUC(signupDomRepo: sl()));
  // sl.registerFactory(() => DeleteAccountUC(userDomRepo: sl()));
  // sl.registerFactory(() => GetUserProfileUC(userDomRepo: sl()));
  sl.registerFactory(() => GetAllCategUC(categDomRepo: sl()));
  sl.registerFactory(() => GetOneCategeUC(categDomRepo: sl()));
  sl.registerFactory(() => SearchCategUC(categDomRepo: sl()));
  sl.registerFactory(() => GetAllProductUC(productDomRepo: sl()));
  sl.registerFactory(() => GetOneProductUC(productDomRepo: sl()));
  sl.registerFactory(() => SearchProdUC(productDomRepo: sl()));
  sl.registerFactory(() => GetTopProductsUC(categDomRepo: sl()));
  // sl.registerFactory(() => GetAllOrdersUC(ordersDomRepo: sl()));
  // sl.registerFactory(() => DeleteCategUC(categDomRepo: sl()));
  // sl.registerFactory(() => CreateCategUC(categDomRepo: sl()));
  // sl.registerFactory(() => UpdateCategUC(categDomRepo: sl()));

  // sl.registerFactory(() => GetProductsUC(progDomRepo: sl()));

  // sl.registerFactory(() => SignUpUserUC(signupDomRepo: sl()));

  // sl.registerFactory(() => GetProDetailsUC(proDetailsDomRepo: sl()));

  // sl.registerFactory(() => GetCartUC(cartDomRepo: sl()));

  //repo

  // sl.registerFactory<SignUpDomRepo>(
  //     () => SignUpDataRepo( remoteDataSource: sl()));

  sl.registerFactory<CategDomRepo>(() => CategDataRepo(remoteDataSource: sl()));
  //
  sl.registerFactory<ProductDomRepo>(() => ProductDataRepo(remoteDataSource: sl()));
  //
  // sl.registerFactory<OrderDomRepo>(
  //     () => OrderDataRepo( remoteDataSource: sl()));

  // sl.registerFactory<ProductsDomRepo>(
//       () => ProductsDataRepo( remoteDataSource: sl()));

//   sl.registerFactory<SignUpDomRepo>(() => SignUpDataRepo(
//        remoteDataSource: sl(), localDataSource: sl()));

  // sl.registerFactory<ProDetailsDomRepo>(() => ProDetailsDataRepo(
//
//         remoteDataSource: sl(),
//       ));

//   sl.registerFactory<CartDomRepo>(() => CartDataRepo(
//
//         remoteDataSource: sl(),
//       ));

//   //datasource

  sl.registerFactory<DioConsumer>(() => DioConsumer(dio: sl()));
  sl.registerFactory<ApiConsumer>(() => DioConsumer(dio: sl()));

  // sl.registerFactory<SignUpRemoteDataSource>(
  //     () => SignUpRemoteDataSourceImpl(dio: sl()));

  sl.registerFactory<CategRemoteDataSource>(
      () => CategRemoteDataSourceImpl(dio: sl()));
  //
  sl.registerFactory<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(dio: sl()));
  //
  //     sl.registerFactory<OrderRemoteDataSource>(
  //     () => OrderRemoteDataSourceImpl(dio: sl()));

//   sl.registerFactory<UserLocalDataSource>(
//       () => UserLocalDataSourceImpl(sp: sl()));

  // sl.registerFactory<ProductsRemoteDataSource>(
//       () => ProductsRemoteDataSourceImpl(dio: sl()));

//   sl.registerFactory<SignUpRemoteDataSource>(
//       () => SignUpRemoteDataSourceImpl(dio: sl()));

//   sl.registerFactory<SignUpLocalDataSource>(
//       () => SignUpLocalDataSourceImpl(sp: sl()));

//   sl.registerFactory<ProDetailsRemoteDataSource>(
//       () => ProDetailsRemoteDataSourceImpl(dio: sl()));

//   sl.registerFactory<CartRemoteDataSource>(
//       () => CartRemoteDataSourceImpl(dio: sl()));

//   //// core

//  sl.registerFactory<Networkinfo>(() => NetworkinfoImpl(netCheck: sl()));

  //// external

  SharedPreferences sp = await SharedPreferences.getInstance();
  sl.registerFactory(() => sp);

  // sl.registerFactory(() => InternetConnectionChecker());

  sl.registerFactory(() => Dio());
}
