import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/add_delete_update_cubit/add_delete_update_cubit.dart';

class PickImageCateg extends StatefulWidget {
  final bool isEdit;
  final String? image;
  const PickImageCateg({super.key, this.image, required this.isEdit});

  @override
  State<PickImageCateg> createState() => _PickImageCategState();
}

class _PickImageCategState extends State<PickImageCateg> {
  @override
  Widget build(BuildContext context) {
    log("111111  IS EDIT <<<<<<<<< ${widget.isEdit}");
    log("111111  IMAGE <<<<<<<<< ${widget.image}");
    log("111111  WEB IMAGE BYTES <<<<<<<<< ${context.read<AddDeleteUpdateCubit>().webImageBytes}");
    return InkWell(
      onTap: () async {
        FilePickerResult? result = await FilePicker.platform
            .pickFiles(type: FileType.image, withData: kIsWeb);
        if (result != null && result.files.isNotEmpty) {
          if (kIsWeb) {
            // On web, use the bytes property
            setState(() {
              context.read<AddDeleteUpdateCubit>().imageName =
                  result.files.single.name;
              context.read<AddDeleteUpdateCubit>().webImageBytes =
                  result.files.single.bytes;

              log("222222  IS EDIT <<<<<<<<< ${widget.isEdit}");
              log("222222  IMAGE <<<<<<<<< ${widget.image}");
              log("222222  WEB IMAGE BYTES <<<<<<<<< ${context.read<AddDeleteUpdateCubit>().webImageBytes}");

              // context.read<AddDeleteUpdateCubit>().img = _webImageBytes!;
            });
          }
        } else {
          print("No file selected.");
        }
      },
      child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                border: Border.all(color: primaryColor, width: 2),
              ),
              width: 400,
              height: 400,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                      child: widget.isEdit == false && widget.image == null
                          ? context
                                      .read<AddDeleteUpdateCubit>()
                                      .webImageBytes ==
                                  null
                              ? Center(
                                  child: Text(
                                  'No image selected !',
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ))
                              : Image.memory(
                                  context
                                      .read<AddDeleteUpdateCubit>()
                                      .webImageBytes!,
                                  width: 300,
                                  height: 300,
                                  fit: BoxFit.fill,
                                )
                          : widget.isEdit &&
                                  context
                                          .read<AddDeleteUpdateCubit>()
                                          .webImageBytes !=
                                      null
                              ? Image.memory(
                                  context
                                      .read<AddDeleteUpdateCubit>()
                                      .webImageBytes!,
                                  width: 300,
                                  height: 300,
                                  fit: BoxFit.fill,
                                )
                              : Image.network(
                                  width: 300,
                                  height: 300,
                                  fit: BoxFit.fill,
                                  widget.image!))))),
    );
  }
}
