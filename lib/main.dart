import 'package:flutter/material.dart';
import 'package:untitled/login_page.dart';
import 'package:untitled/sign_up_page.dart.dart';
import 'package:untitled/whatsapp_home_page.dart';
import 'pages/sign_up_page.dart';
void main() {
  runApp(SignUpApp());
}

class SignUpApp extends StatelessWidget {
  const SignUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      //home: SignUpPage(),
      //home:LoginPage(),
      home:WhatsAppHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
