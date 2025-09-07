import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/app_language/app_locale.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/core/utilities/pass_cubit.dart';
import 'package:sweet_shop_a/core/utilities/snakBar.dart';
import 'package:sweet_shop_a/features/customer/page/customer_page.dart';
import 'package:sweet_shop_a/features/home/page/home_page.dart';
import 'package:sweet_shop_a/features/signin/cubit/signin cubit/signin_cubit.dart';
import 'package:sweet_shop_a/features/signin/cubit/signin cubit/signin_state.dart';
import 'package:sweet_shop_a/main.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  Pass passCuibt = Pass();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<SigninCubit, SigninState>(
        listener: (context, state) {
          if (state is SigninSuccess) {
            ShowSnakBar().MessageSnakBar(
              context: context,
              message: AppLocale.get(AppLocale.signinSuccess),
            );
            Future.delayed(const Duration(milliseconds: 700), () {
              if (mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomePage(),
                  ),
                );
              }
            });
          } else if (state is SigninFailure) {
            ShowSnakBar().ErrorSnakBar(
              context: context,
              message: state.errMsg.toString(),
            );
          }
        },
        builder: (context, state) {
          return Directionality(
            textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
            child: Center(
              child: Container(
                margin: const EdgeInsets.only(top: 75),
                width: 400,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Brightness.dark == Theme.of(context).brightness
                      ? darkPrimaryColor
                      : lightPrimaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 30),
                    Text(
                      AppLocale.get(AppLocale.titleSignin),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      height: 270,
                      child: Form(
                        key: context.read<SigninCubit>().siginForm,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 80,
                              width: 300,
                              child: TextFormField(
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                style: Theme.of(context).textTheme.displaySmall,
                                onSaved: (value) {},
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppLocale.get(AppLocale.waringEmail);
                                  } else if (!emailRegExp.hasMatch(value)) {
                                    return AppLocale.get(
                                        AppLocale.notTrueEmail);
                                  }
                                  return null;
                                },
                                controller:
                                    context.read<SigninCubit>().emailController,
                                cursorHeight: 25,
                                textAlignVertical: TextAlignVertical.center,
                                decoration: InputDecoration(
                                  errorStyle: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(color: Colors.red),
                                  hintStyle:
                                      Theme.of(context).textTheme.displaySmall,
                                  iconColor: primaryColor,
                                  prefixIcon: const Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    child: Icon(
                                      Icons.email_outlined,
                                      color: primaryColor,
                                    ),
                                  ),
                                  hintText: AppLocale.get(AppLocale.email),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            BlocBuilder<Pass, bool>(
                              bloc: passCuibt,
                              builder: (context, state) {
                                return SizedBox(
                                  height: 80,
                                  width: 300,
                                  child: TextFormField(
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onSaved: (val) {},
                                    validator: (value) {
                                      if (value!.length < 8) {
                                        return AppLocale.get(
                                            AppLocale.waringPass);
                                      }
                                      return null;
                                    },
                                    obscureText: state,
                                    controller: context
                                        .read<SigninCubit>()
                                        .passController,
                                    cursorHeight: 25,
                                    textAlignVertical: TextAlignVertical.center,
                                    decoration: InputDecoration(
                                      errorStyle: Theme.of(context)
                                          .textTheme
                                          .displaySmall!
                                          .copyWith(
                                            color: Colors.red.shade700,
                                          ),
                                      hintText:
                                          AppLocale.get(AppLocale.password),
                                      hintStyle: Theme.of(context)
                                          .textTheme
                                          .displayMedium!,
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          passCuibt.togglePass();
                                        },
                                        icon: Icon(
                                          size: 20,
                                          color: primaryColor,
                                          state
                                              ? Icons.visibility_outlined
                                              : Icons.visibility_off_outlined,
                                        ),
                                      ),
                                      prefixIcon: const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: Icon(
                                          Icons.password_rounded,
                                          color: primaryColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    MaterialButton(
                      minWidth: 200,
                      height: 60,
                      color: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      onPressed: () {
                        context.read<SigninCubit>().signin();
                      },
                      child: BlocBuilder<SigninCubit, SigninState>(
                        builder: (context, state) {
                          if (state is SigninLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return Text(
                            AppLocale.get(AppLocale.signin),
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? darkColor
                                      : lightColor,
                                ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppLocale.get(AppLocale.notHaveAccount),
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium!
                              .copyWith(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            AppLocale.get(AppLocale.signup),
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium!
                                .copyWith(
                                  color: primaryColor,
                                  decoration: TextDecoration.underline,
                                  decorationColor: primaryColor,
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
