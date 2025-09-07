import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mime/mime.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_state.dart';

class AddDeleteUpdateCubit extends Cubit<AddDeleteUpdateState> {
  AddDeleteUpdateCubit(this.api) : super(AddDeleteUpdateInitial());

  ApiConsumer api;
  GlobalKey<FormState> addCategForm = GlobalKey();

  TextEditingController nameCategArCon = TextEditingController();
  TextEditingController nameCategEnCon = TextEditingController();

  TextEditingController descCategArCon = TextEditingController();
  TextEditingController descCategEnCon = TextEditingController();

  Uint8List? webImageBytes;
  String? imageName, id;

  Future<void> insertCategory(
      {required Uint8List? imageBytes,
      required String? imgName,
      required Map<String, String>? name,
      required Map<String, String>? description}) async {
    try {

      emit(AddDeleteUpdateLoading());

      if (addCategForm.currentState!.validate() &&
          imgName != null &&
          imageBytes != null &&
          name != null &&
          description != null) {

        addCategForm.currentState!.save();

        final formData = FormData.fromMap({
          'name.ar': name!['ar'],
          'name.en': name['en'],
          'descreption.ar': description!['ar'],
          'descreption.en': description['en'],
          'image': MultipartFile.fromBytes(
            imageBytes,
            filename: imgName,
            contentType: DioMediaType.parse(
                lookupMimeType('', headerBytes: imageBytes) ?? 'image/jpeg'),
          ),
        });

        final response = await api.post(
          EndPoints.baseUrl + EndPoints.categories,
          data: formData,
        );

        emit(AddDeleteUpdateSuccess());

        

      } else {
        emit(const AddDeleteUpdateFailure(errMsg: "Check on fields !!"));
        
      }
    } on ServerDioException catch (e) {
     
      emit(AddDeleteUpdateFailure(errMsg: e.errorModel.msg));
    }
  }

  Future<void> updateCategory(
      {required Uint8List? imageBytes,
      required String? imgName,
      required String? id,
      required Map<String, String>? name,
      required Map<String, String>? description}) async {
    try {

      emit(AddDeleteUpdateLoading());

      addCategForm.currentState!.save();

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
          "${EndPoints.baseUrl}${EndPoints.categories}$id",
          data: formData);

      emit(AddDeleteUpdateSuccess());
    } on ServerDioException catch (e) {
      
      emit(AddDeleteUpdateFailure(errMsg: e.errorModel.msg));
    }
  }

  Future<void> deleteCategory({
    required String idC,
  }) async {
    try {

      emit(AddDeleteUpdateLoading());

      await api.delete("${EndPoints.baseUrl}${EndPoints.categories}$idC");

      emit(AddDeleteUpdateSuccess());
    } on ServerDioException catch (e) {
      emit(AddDeleteUpdateFailure(errMsg: e.errorModel.msg));
    }
  }
}
