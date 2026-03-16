import 'package:flutter/material.dart';

class CustomTabSection extends StatelessWidget {
  const CustomTabSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TabBar(
          dividerColor: Colors.white,
          tabAlignment: .start,
          isScrollable: true,
          labelColor: Colors.deepPurple,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.deepPurple,
          tabs: [
            Tab(text: 'All'),
            Tab(text: 'Novels'),
            Tab(text: 'Self Love'),
            Tab(text: 'Science'),
            Tab(text: 'Romantic'),
          ],
        ),

        SizedBox(
          height: 700,
          child: TabBarView(
            children: [
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 327,
                          height: 214,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Row(
                            mainAxisAlignment: .start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.1.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Braight Voung',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'16.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.2.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Where are you?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'20.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.3.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The DA VICI CODE',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 100),
                                  child: Text(
                                    r'27.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.4.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'Carrie Flsher',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'20.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.5.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 60),
                                  child: Text(
                                    'The Good Sister',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 110),
                                  child: Text(
                                    r'30.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.6.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The Waiting',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'50.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 327,
                          height: 214,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Row(
                            mainAxisAlignment: .start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.1.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Braight Voung',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'16.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.2.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Where are you?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'20.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.3.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The DA VICI CODE',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 100),
                                  child: Text(
                                    r'27.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.4.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'Carrie Flsher',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'20.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.5.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 60),
                                  child: Text(
                                    'The Good Sister',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 110),
                                  child: Text(
                                    r'30.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.6.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The Waiting',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'50.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 327,
                          height: 214,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Row(
                            mainAxisAlignment: .start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.1.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Braight Voung',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'16.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.2.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Where are you?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'20.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.3.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The DA VICI CODE',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 100),
                                  child: Text(
                                    r'27.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.4.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'Carrie Flsher',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'20.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.5.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 60),
                                  child: Text(
                                    'The Good Sister',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 110),
                                  child: Text(
                                    r'30.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.6.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The Waiting',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'50.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 327,
                          height: 214,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Row(
                            mainAxisAlignment: .start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.1.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Braight Voung',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'16.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.2.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Where are you?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'20.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.3.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The DA VICI CODE',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 100),
                                  child: Text(
                                    r'27.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.4.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'Carrie Flsher',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'20.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.5.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 60),
                                  child: Text(
                                    'The Good Sister',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 110),
                                  child: Text(
                                    r'30.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.6.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The Waiting',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'50.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 327,
                          height: 214,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Row(
                            mainAxisAlignment: .start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.1.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Braight Voung',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'16.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.2.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Where are you?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'20.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.3.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The DA VICI CODE',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 100),
                                  child: Text(
                                    r'27.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.4.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'Carrie Flsher',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'20.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.5.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 60),
                                  child: Text(
                                    'The Good Sister',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 110),
                                  child: Text(
                                    r'30.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.6.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The Waiting',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'50.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 327,
                          height: 214,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Row(
                            mainAxisAlignment: .start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.1.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Braight Voung',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'16.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Container(
                                    width: 158,
                                    height: 158,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(20),
                                      color: Colors.white,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          'Image/images/Category.2.png',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 40),
                                    child: Text(
                                      'Where are you?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: .bold,
                                        fontStyle: .italic,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 90),
                                    child: Text(
                                      r'20.99$',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.3.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The DA VICI CODE',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 100),
                                  child: Text(
                                    r'27.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.4.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'Carrie Flsher',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'20.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 327,
                        height: 214,
                        decoration: BoxDecoration(color: Colors.white),
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.5.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 60),
                                  child: Text(
                                    'The Good Sister',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 110),
                                  child: Text(
                                    r'30.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Container(
                                  width: 158,
                                  height: 158,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'Image/images/Category.6.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40),
                                  child: Text(
                                    'The Waiting',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                      fontStyle: .italic,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 90),
                                  child: Text(
                                    r'50.99$',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryList(String text) {
    return Center(child: Text(text, style: const TextStyle(fontSize: 16)));
  }
}
