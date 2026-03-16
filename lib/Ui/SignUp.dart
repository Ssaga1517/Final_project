import 'package:flutter/material.dart';
import 'LogInScreen.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

TextEditingController controller2 = TextEditingController();
TextEditingController controller3 = TextEditingController();
TextEditingController controller4 = TextEditingController();

GlobalKey<FormState> key = GlobalKey();
bool m = true;

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: .infinity,
        height: .infinity,
        decoration: BoxDecoration(color: Colors.white),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: key,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: Icon(Icons.arrow_back, size: 27),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontStyle: .italic,
                      color: Colors.black,
                      fontWeight: .bold,
                      fontSize: 35,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Create account and choose favorite menu.',
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Name',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: .bold,
                    ),
                  ),
                  SizedBox(height: 7),
                  TextFormField(
                    validator: (value) =>
                        (value!.length > 2) ? null : 'Invalid Name',
                    controller: controller2,
                    decoration: InputDecoration(
                      hintText: 'Your name',
                      filled: true,
                      fillColor: Colors.grey[50],
                      suffixIcon: Icon(Icons.person_outline, color: Colors.black),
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
                  SizedBox(height: 13),
                  Text(
                    'Email',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: .bold,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 7),
                  TextFormField(
                    validator: (value) =>
                        (value!.isValidEmail()) ? null : 'Invalid Email',
                    controller: controller3,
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
                    controller: controller4,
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
                  SizedBox(height: 25),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (key.currentState!.validate()) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                            (routes) => false,
                          );
                        }
                        ;
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(25),
                        ),
                        backgroundColor: Colors.deepPurple,
                        minimumSize: Size(327, 48),
                      ),
                      child: Text(
                        'Register',
                        style: TextStyle(color: Colors.white, fontWeight: .bold),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        'Have an account?',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                          fontStyle: .italic,
                        ),
                      ),
                      SizedBox(width: 10),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                            (routes) => false,
                          );
                        },
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 80),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'By clicking Register, you agree to our ',
                          style: TextStyle(color: Colors.grey, fontWeight: .bold),
                        ),
                        Text(
                          'Terms and Data Policy.',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: .bold,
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
