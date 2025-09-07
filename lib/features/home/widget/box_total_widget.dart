import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/features/home/cubit/counters%20cubit/counters_cubit.dart';
import 'package:sweet_shop_a/main.dart';

class BoxTotalWidget extends StatefulWidget {
  final String title;
  final double val;
  final Color color1, color2;

  const BoxTotalWidget({
    super.key,
    required this.title,
    required this.color1,
    required this.color2,
    required this.val,
  });

  @override
  State<BoxTotalWidget> createState() => _BoxTotalWidgetState();
}

class _BoxTotalWidgetState extends State<BoxTotalWidget> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: w / 7.9,
          height: 120,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [widget.color1, widget.color2]),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium!
                      .copyWith(color: lightColor),
                ),
              ),
              Text(
                widget.val.round() > 500
                    ? localization.currentLocale!.languageCode == 'ar'
                        ? "${widget.val.round()} ل.س"
                        : "${widget.val.round()} SYP"
                    : "${widget.val.round()}",
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium!
                    .copyWith(color: lightColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
