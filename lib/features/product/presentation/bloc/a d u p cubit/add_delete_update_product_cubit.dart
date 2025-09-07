import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_state.dart';

class AddDeleteUpdateProductCubit extends Cubit<AddDeleteUpdateProductState> {
  AddDeleteUpdateProductCubit(this.api)
      : super(AddDeleteUpdateProductInitial());

  ApiConsumer api;
  GlobalKey<FormState> addProductForm = GlobalKey();

  TextEditingController nameProductArCon = TextEditingController();
  TextEditingController nameProductEnCon = TextEditingController();

  TextEditingController descProductArCon = TextEditingController();
  TextEditingController descProductEnCon = TextEditingController();

  TextEditingController flavorProductArCon = TextEditingController();
  TextEditingController flavorProductEnCon = TextEditingController();

  TextEditingController priceSmallCon = TextEditingController();
  TextEditingController priceMiddleCon = TextEditingController();
  TextEditingController priceLargeCon = TextEditingController();

  Uint8List? webImageBytes;
  String? imageName, id;

  Future<void> insertProduct(
      {required Uint8List? imageBytes,
      required String? imgName,
      required String? idCateg,
      required Map<String, String>? name,
      required Map<String, String>? flavor,
      required List<Map<String, String>>? size,
      required Map<String, String>? description}) async {
    try {
      emit(AddDeleteUpdateProductLoading());

      log("size![0]['ar'] ${size![0]['ar']}");
      log("size![0]['en'] ${size[0]['en']}");
      log("size![0]['price'] ${size[0]['price']}");

      final formData = FormData.fromMap({
        'name.ar': name!['ar'],
        'name.en': name['en'],
        'description.ar': description!['ar'],
        'description.en': description['en'],
        'flavor.ar': flavor!['ar'],
        'flavor.en': flavor['en'],
        'categurie': idCateg,
        'size.0.en': size[0]['en'],
        'size.0.ar': size[0]['ar'],
        'size.0.price': size[0]['price'],
        'image': MultipartFile.fromBytes(
          imageBytes!,
          filename: imgName,
          contentType: DioMediaType.parse(
              lookupMimeType('', headerBytes: imageBytes) ?? 'image/jpeg'),
        ),
      });

      final response = await api.post(
        EndPoints.baseUrl + EndPoints.products,
        data: formData,
      );

      emit(AddDeleteUpdateProductSuccess());
    } on ServerDioException catch (e) {
      emit(AddDeleteUpdateProductFailure(errMsg: e.errorModel.msg));
    }
  }

  Future<void> updateProduct(
      {required Uint8List? imageBytes,
      required String? imgName,
      required String? idP,
      required Map<String, String>? name,
      required Map<String, String>? description}) async {
    try {
      emit(AddDeleteUpdateProductLoading());

      addProductForm.currentState!.save();

      final formData = FormData.fromMap({
        'name.ar': name != null ? name['ar'] : null,
        'name.en': name != null ? name['en'] : "",
        'descreption.ar': description != null ? description['ar'] : "",
        'descreption.en': description != null ? description['en'] : "",
        'image': MultipartFile.fromBytes(
          imageBytes!,
          filename: imgName,
          contentType: DioMediaType.parse(
              lookupMimeType('', headerBytes: imageBytes) ?? 'image/jpeg'),
        ),
      });

      final response = await api.patch(
          "${EndPoints.baseUrl}${EndPoints.products}$idP",
          data: formData);

      emit(AddDeleteUpdateProductSuccess());
    } on ServerDioException catch (e) {
      emit(AddDeleteUpdateProductFailure(errMsg: e.errorModel.msg));
    }
  }

  Future<void> deleteProduct({
    required String idP,
  }) async {
    try {
      emit(AddDeleteUpdateProductLoading());

      await api.delete("${EndPoints.baseUrl}${EndPoints.products}$idP");

      emit(AddDeleteUpdateProductSuccess());
    } on ServerDioException catch (e) {
      emit(AddDeleteUpdateProductFailure(errMsg: e.errorModel.msg));
    }
  }
}
