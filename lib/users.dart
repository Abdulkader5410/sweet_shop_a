import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/main.dart';

class Users extends StatefulWidget {
  const Users({super.key});

  @override
  State<Users> createState() => _UsersState();
}

class _UsersState extends State<Users> {
  ApiConsumer api = DioConsumer(dio: Dio());

  Future<dynamic> getAllUsers() async {
    try {
      Map<String, dynamic> response2 =
          await api.get(EndPoints.baseUrl + EndPoints.users);

      print("response  >>>>>>>>>>>>>>>>>>  ${response2['doc']}");
      return response2;
    } catch (e) {
      print("E  :  $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    getAllUsers();

    return Scaffold(
      body: FutureBuilder(
          future: getAllUsers(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            if (snapshot.hasData) {
              print(
                  "SNAPSHOT DATA LENGTH ???????  ${snapshot.data!['doc'][9]['email']}");

              return SizedBox(
                height: 500,
                child: ListView.builder(
                  itemCount: snapshot.data!['results'],
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        snapshot.data['doc'][index]['email'],
                        
                        style: TextStyle(color: Colors.white, fontFamily: 'roboto', ),
                      ),
                    );
                  },
                ),
              );
            } else {
              return Container(
                width: 100,
                height: 100,
                color: Colors.white,
              );
            }
          }),
    );
  }
}
