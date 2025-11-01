import 'package:api_flutter/controller/dependency_injection.dart';
import 'package:api_flutter/views/gated_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  DependencyInjection.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      debugShowCheckedModeBanner: false,

      // home: GetApi(),
      // // home: PostScreen(),
      home: RegisterPage(),
      // // home: UserListScreen(),
      // home: UdpateUser(user: demoUser),
    );
  }
}
