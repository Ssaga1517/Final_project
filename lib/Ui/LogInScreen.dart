import 'dart:developer';
import 'package:final_project/Ui/HomeScreen.dart';
import 'package:final_project/Ui/SignUp.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController controller = TextEditingController();
  TextEditingController controller1 = TextEditingController();

  GlobalKey<FormState> key = GlobalKey();
  bool m = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: key,
        child: Container(
          width: .infinity,
          height: .infinity,
          decoration: BoxDecoration(color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              top: 70,
              bottom: 70,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Welcome Back',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: .bold,
                          fontSize: 30,
                          fontStyle: .italic,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.waving_hand, color: Colors.yellow),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Sign in to your account',
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                  SizedBox(height: 25),
                  Text(
                    'Email',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: .bold,
                      fontStyle: .italic,
                    ),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    validator: (value) =>
                        (value!.isValidEmail()) ? null : 'Invalid Email',
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Your email',
                      filled: true,
                      fillColor: Colors.grey[50],
                      suffixIcon: Icon(Icons.email, color: Colors.black),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.redAccent),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Password',
                    style: TextStyle(color: Colors.black, fontWeight: .bold),
                  ),
                  SizedBox(height: 5),
                  TextFormField(
                    validator: (value) =>
                        (value!.length > 8) ? null : 'Invalid Email',
                    controller: controller1,
                    decoration: InputDecoration(
                      hintText: 'Your password',
                      filled: true,
                      fillColor: Colors.grey[50],
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            m = !m;
                          });
                        },
                        icon: m
                            ? Icon(Icons.visibility_off_outlined)
                            : Icon(Icons.visibility_outlined),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.redAccent),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                      ),
                    ),
                    enabled: true,
                    obscureText: m ? true : false,
                  ),
                  SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      log('Forget Password?');
                    },
                    child: Text(
                      'Forget Password?',
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: .bold,
                        fontStyle: .italic,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (key.currentState!.validate()) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => HomeScreen()),
                            (routes) => false,
                          );
                        };
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(25),
                        ),
                        backgroundColor: Colors.deepPurple,
                        minimumSize: Size(327, 48),
                      ),
                      child: Text(
                        'Login',
                        style: TextStyle(color: Colors.white, fontWeight: .bold),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: Colors.grey,
                          fontStyle: .italic,
                          fontSize: 15,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => Signup()),
                          );
                        },
                        child: Text('Sign Up',style: TextStyle(fontWeight: .bold),),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: Divider(endIndent: 7)),
                      Text('Or with', style: TextStyle(color: Colors.grey)),
                      Expanded(child: Divider(indent: 7)),
                    ],
                  ),
                  SizedBox(height: 15),
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 327,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Image.asset("Image/images/Google.png"),
                              SizedBox(width: 10),
                              Text(
                                "Sign in with Google",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: .bold,
                                  fontStyle: .italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          width: 327,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Icon(Icons.apple_outlined),
                              SizedBox(width: 10),
                              Text(
                                "Sign in with Apple",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: .bold,
                                  fontStyle: .italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}
