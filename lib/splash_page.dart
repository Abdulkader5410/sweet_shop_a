import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/app_theme/app_theme.dart';
import 'package:sweet_shop_a/main.dart';
import 'package:sweet_shop_a/users.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  String _displayText1 = "";
  String text1 = "Sweet";

  Timer? _timer;
  bool isMoved = false;
  double _op = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(milliseconds: 500),
      () {
        _startTyping();
      },
    );

    Future.delayed(
      const Duration(milliseconds: 1200),
      () {
        isMoved = true;
        _op = 1;
        Future.delayed(const Duration(milliseconds: 1700), () {});
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _timer!.cancel();
  }

  //this fun to typnig title with animation
  void _startTyping() {
    _timer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      setState(() {
        if (_displayText1.length != text1.length) {
          _displayText1 += text1[_displayText1.length];
        } else {
          _timer!.cancel();
        }
      });
    });
  }

  ApiConsumer api = DioConsumer(dio: Dio());

  Future<dynamic> getAllUsers() async {
    try {
      final body = {
        ApiKey.password: "123454321",
        ApiKey.email: "nour@gmail.com",
      };

      Map<String, dynamic> response1 =
          await api.post(EndPoints.baseUrl + EndPoints.login, data: body);

      sp.setString("token", response1['token']);

      Future.delayed(Duration(seconds: 3), () async {
        Map<String, dynamic> response2 =
            await api.get(EndPoints.baseUrl + EndPoints.users);

        print("response  >>>>>>>>>>>>>>>>>>  ${response2['doc'][0]['email']}");
      });
    } catch (e) {
      print("E  :  $e");
    }
  }

  Future<void> signinUser() async {
    final body = {
      ApiKey.password: "123454321",
      ApiKey.email: "nour@gmail.com",
    };

    Map<String, dynamic> response1 =
        await api.post(EndPoints.baseUrl + EndPoints.login, data: body);

    sp.setString("token", response1['token']);
  }

  @override
  Widget build(BuildContext context) {
    signinUser();
    return Scaffold(
      body: Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Users(),
                  ));
            },
            child: Positioned(
              bottom: 0,
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                  decoration: BoxDecoration(
                      color: darkPrimaryColor.withOpacity(0.5),
                      image: const DecorationImage(
                          fit: BoxFit.cover,
                          opacity: 0.2,
                          image: AssetImage(
                            "assets/images/sw4.jpg",
                          )))),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 50),
            // color: lightColor,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _displayText1,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 35,
                      letterSpacing: 3,
                      color: lightPrimaryColor,
                      shadows: [
                        const Shadow(
                            blurRadius: 20,
                            color: lightPrimaryColor,
                            offset: Offset(5, 5))
                      ],
                    ), // style: const TextStyle(
                    //     shadows: [
                    //       Shadow(
                    //           blurRadius: 20,
                    //           color: primaryColor,
                    //           offset: Offset(5, 10))
                    //     ],
                    //     color: primaryColor,
                    //     fontSize: 35,
                    //     fontFamily: 'vip',
                    //     fontWeight: FontWeight.w600)
                  ),
                  AnimatedAlign(
                    alignment: isMoved ? Alignment.center : Alignment.topCenter,
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.bounceOut,
                    child: AnimatedOpacity(
                      opacity: _op,
                      duration: const Duration(milliseconds: 700),
                      child: Text(
                        " y",
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 35,
                          color: primaryColor,
                          shadows: [
                            const Shadow(
                                blurRadius: 20,
                                color: primaryColor,
                                offset: Offset(5, 5))
                          ],
                        ),

                        // style: TextStyle(
                        //     shadows: [
                        //       Shadow(
                        //           blurRadius: 20,
                        //           color: darkPrimaryColor,
                        //           offset: Offset(5, 10))
                        //     ],
                        //     color: darkPrimaryColor,
                        //     fontSize: 40,
                        //     fontFamily: 'vip',
                        //     fontWeight: FontWeight.w900)
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}