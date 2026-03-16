import 'package:final_project/Ui/HomeScreen.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: .infinity,
        height: .infinity,
        decoration: BoxDecoration(color: Colors.white),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Center(
            child: Column(
              children: [
                Stack(
                  alignment: .center,
                  children: [
                    Align(
                      alignment: .centerLeft,
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => HomeScreen(),
                            ),
                            (routes) => false,
                          );
                        },
                        icon: Icon(Icons.arrow_back, size: 25),
                      ),
                    ),
                    Text(
                      'Notification',
                      style: TextStyle(
                        fontStyle: .italic,
                        fontWeight: .bold,
                        color: Colors.black,
                        fontSize: 25,
                      ),
                      textAlign: .center,
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Align(
                  alignment: .topLeft,
                  child: Text(
                    'Current',
                    style: TextStyle(
                      fontWeight: .bold,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: .infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadiusGeometry.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            image: DecorationImage(
                              image: AssetImage('Image/images/Category.3.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            SizedBox(height: 20),
                            Text(
                              'Carrie Fisher',
                              style: TextStyle(
                                fontWeight: .bold,
                                color: Colors.black,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'On the way',
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: Colors.blue,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadiusGeometry.circular(
                                      100,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  '1 items',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: .topLeft,
                  child: Text(
                    'October 2021',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: .bold,
                      fontSize: 23,
                    ),
                  ),
                ),
                SizedBox(height: 10),

                Container(
                  width: .infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadiusGeometry.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: .start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            image: DecorationImage(
                              image: AssetImage('Image/images/Category.4.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            SizedBox(height: 20),
                            Text(
                              'The Da vinci Code',
                              style: TextStyle(
                                fontWeight: .bold,
                                color: Colors.black,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'Delivered',
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: Colors.green,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadiusGeometry.circular(
                                      100,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  '1 items',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    // fontWeight: .bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: .infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadiusGeometry.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: .start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            image: DecorationImage(
                              image: AssetImage('Image/images/Category.6.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            SizedBox(height: 20),
                            Text(
                              'Carrie Fisher',
                              style: TextStyle(
                                fontWeight: .bold,
                                color: Colors.black,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'Delivered',
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: Colors.green,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadiusGeometry.circular(
                                      100,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  '5 items',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    // fontWeight: .bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: .infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadiusGeometry.circular(15),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: .start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            image: DecorationImage(
                              image: AssetImage('Image/images/Category.1.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            SizedBox(height: 20),
                            Text(
                              'The Waiting',
                              style: TextStyle(
                                fontWeight: .bold,
                                color: Colors.black,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  'Cancelled',
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: Colors.redAccent,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadiusGeometry.circular(
                                      100,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  '2 items',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    // fontWeight: .bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
