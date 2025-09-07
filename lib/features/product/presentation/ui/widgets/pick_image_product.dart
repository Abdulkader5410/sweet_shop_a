import 'dart:developer';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/a%20d%20u%20p%20cubit/add_delete_update_product_cubit.dart';

class PickImageProduct extends StatefulWidget {
  final bool isEdit;
  final String? image;
  const PickImageProduct({super.key, this.image, required this.isEdit});

  @override
  State<PickImageProduct> createState() => _PickImageProductState();
}

class _PickImageProductState extends State<PickImageProduct> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        FilePickerResult? result = await FilePicker.platform
            .pickFiles(type: FileType.image, withData: kIsWeb);
        if (result != null && result.files.isNotEmpty) {
          if (kIsWeb) {
            // On web, use the bytes property
            setState(() {
              context.read<AddDeleteUpdateProductCubit>().imageName =
                  result.files.single.name;
              context.read<AddDeleteUpdateProductCubit>().webImageBytes =
                  result.files.single.bytes;

              // context.read<AddDeleteUpdateProductCubit>().img = _webImageBytes!;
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
              width: 150,
              height: 150,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                      child: widget.isEdit == false && widget.image == null
                          ? context
                                      .read<AddDeleteUpdateProductCubit>()
                                      .webImageBytes ==
                                  null
                              ? Center(
                                  child: Text(
                                  'No image selected !',
                                  style:
                                      Theme.of(context).textTheme.displayMedium,
                                ))
                              : Image.memory(
                                  context
                                      .read<AddDeleteUpdateProductCubit>()
                                      .webImageBytes!,
                                  width: 300,
                                  height: 300,
                                  fit: BoxFit.fill,
                                )
                          : widget.isEdit &&
                                  context
                                          .read<AddDeleteUpdateProductCubit>()
                                          .webImageBytes !=
                                      null
                              ? Image.memory(
                                  context
                                      .read<AddDeleteUpdateProductCubit>()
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
