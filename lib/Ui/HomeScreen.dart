import 'dart:developer';
import 'package:final_project/Ui/LogInScreen.dart';
import 'package:flutter/material.dart';
import 'package:final_project/Ui/NotificationScreen.dart';
import 'package:dots_indicator/dots_indicator.dart';
import '../logic/List.dart';
import '../logic/TapBar.dart';
import '../logic/cart_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CartModel> cartList = [
    CartModel(price: 20.99, numbers: 2),
    CartModel(price: 27.12, numbers: 1),
  ];

  double calculate() {
    return cartList.fold(0, (sum, item) => sum + (item.price * item.numbers));
  }

  int selectedIndex = 0;
  double shippingFee = 30.0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (val) {
            setState(() {
              selectedIndex = val;
            });
          },
          backgroundColor: Colors.grey,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,

          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.article_outlined),
              label: 'Category',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cert',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
        body: IndexedStack(
          index: selectedIndex,
          children: [
            Container(
              width: .infinity,
              height: .infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 10,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              log('Search Botton');
                            },
                            icon: Icon(Icons.search, color: Colors.deepPurple),
                            iconSize: 30,
                          ),
                          Text(
                            'Home',
                            style: TextStyle(
                              fontWeight: .bold,
                              fontStyle: .italic,
                              color: Colors.deepPurple,
                              fontSize: 27,
                            ),
                            textAlign: .center,
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => NotificationScreen(),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.notifications_active_outlined,
                              color: Colors.deepPurple,
                            ),
                            iconSize: 25,
                          ),
                        ],
                      ),
                      Container(
                        height: 146,
                        width: MediaQuery.of(context).size.width * 0.9,
                        decoration: BoxDecoration(
                          color: Colors.purple.shade100,
                          borderRadius: BorderRadiusGeometry.circular(10),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 20.0,
                                  top: 20.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(
                                      'Special Offer',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontStyle: .italic,
                                        fontWeight: .bold,
                                        fontSize: 25,
                                      ),
                                    ),

                                    Text(
                                      'Discount 25%',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 17,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: () {
                                        log('Order Now');
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.deepPurple,
                                      ),
                                      child: Text(
                                        'Order Now',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width: 99,
                              height: 145,
                              decoration: BoxDecoration(
                                color: Colors.purple.shade100,
                                borderRadius: BorderRadiusGeometry.circular(10),
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Category.7.png',
                                  ),
                                  alignment: .topRight,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      DotsIndicator(
                        dotsCount: logicList.length,
                        position: selectedIndex.toDouble(),
                        decorator: DotsDecorator(
                          color: Colors.grey,
                          activeColor: Colors.deepPurple,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            'Top of Week',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: .bold,
                              fontStyle: .italic,
                              fontSize: 20,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              log('See All');
                            },
                            child: Text(
                              'See all',
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: .bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          spacing: 15,
                          children: [
                            Column(
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.white,
                                      isScrollControlled: true,
                                      showDragHandle: true,
                                      builder: (context) {
                                        return SingleChildScrollView(
                                          child: Container(
                                            height: 600,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                right: 15,
                                                left: 15,
                                                top: 10,
                                              ),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    width: 237,
                                                    height: 250,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadiusGeometry.circular(
                                                            20,
                                                          ),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                          'Image/images/Top of week.1.png',
                                                        ),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        .spaceBetween,
                                                    children: [
                                                      Text(
                                                        'The Kite Runner',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight: .bold,
                                                          fontSize:
                                                              MediaQuery.of(
                                                                context,
                                                              ).size.width *
                                                              0.05,
                                                        ),
                                                      ),
                                                      Icon(
                                                        Icons.favorite_rounded,
                                                        color:
                                                            Colors.deepPurple,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Align(
                                                    alignment: .topLeft,
                                                    child: Image.asset(
                                                      'Image/images/Frame.png',
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Text(
                                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.',
                                                    style: TextStyle(
                                                      color:
                                                          Colors.grey.shade500,
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                      right:
                                                          MediaQuery.of(
                                                            context,
                                                          ).size.width *
                                                          0.7,
                                                    ),
                                                    child: Text(
                                                      'Review',
                                                      style: TextStyle(
                                                        fontWeight: .bold,
                                                        color: Colors.black,
                                                        fontSize:
                                                            MediaQuery.of(
                                                              context,
                                                            ).size.width *
                                                            0.05,
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color: Colors.black,
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        '(4.0)',
                                                        style: TextStyle(
                                                          fontWeight: .bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    children: [
                                                      Container(
                                                        width: 106,
                                                        height: 40,
                                                        decoration: BoxDecoration(
                                                          color: Colors
                                                              .grey
                                                              .shade300,
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                15,
                                                              ),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              .center,
                                                          children: [
                                                            IconButton(
                                                              onPressed: () {
                                                                log(
                                                                  'Remove Item',
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .remove_circle,
                                                                color: Colors
                                                                    .grey
                                                                    .shade500,
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            Text(
                                                              '1',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    .bold,
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            IconButton(
                                                              onPressed: () {
                                                                log('Add Item');
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .add_circle,
                                                                color: Colors
                                                                    .deepPurple,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        r'39.99$',
                                                        style: TextStyle(
                                                          color:
                                                              Colors.deepPurple,
                                                          fontWeight: .bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        .spaceBetween,
                                                    children: [
                                                      ElevatedButton(
                                                        onPressed: () {
                                                          log(
                                                            'Continue shopping',
                                                          );
                                                        },
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors
                                                                      .deepPurple,
                                                              minimumSize: Size(
                                                                200,
                                                                48,
                                                              ),
                                                            ),
                                                        child: Text(
                                                          "Continue shopping",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight: .bold,
                                                          ),
                                                        ),
                                                      ),
                                                      TextButton(
                                                        onPressed: () {
                                                          log('View cart');
                                                        },
                                                        child: Text(
                                                          'View cart',
                                                          style: TextStyle(
                                                            color: Colors
                                                                .deepPurple,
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
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    width: 127,
                                    height: 198,
                                    child: Column(
                                      children: [
                                        Image.asset(
                                          'Image/images/Top of week.1.png',
                                          width: 127,
                                          height: 150,
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 17,
                                          ),
                                          child: Text(
                                            'The Kite Runner',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: .bold,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 80,
                                          ),
                                          child: Text(
                                            r'14.99$',
                                            style: TextStyle(
                                              color: Colors.deepPurple,
                                              fontWeight: .bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.white,
                                      isScrollControlled: true,
                                      showDragHandle: true,
                                      builder: (context) {
                                        return SingleChildScrollView(
                                          child: Container(
                                            height: 600,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                right: 15,
                                                left: 15,
                                                top: 10,
                                              ),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    width: 237,
                                                    height: 250,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadiusGeometry.circular(
                                                            20,
                                                          ),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                          'Image/images/Top of week.2.png',
                                                        ),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        .spaceBetween,
                                                    children: [
                                                      Text(
                                                        'The Kite Runner',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight: .bold,
                                                          fontSize: 20,
                                                        ),
                                                      ),
                                                      Icon(
                                                        Icons.favorite_rounded,
                                                        color:
                                                            Colors.deepPurple,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Align(
                                                    alignment: .topLeft,
                                                    child: Image.asset(
                                                      'Image/images/Frame.png',
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Text(
                                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.',
                                                    style: TextStyle(
                                                      color:
                                                          Colors.grey.shade500,
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Align(
                                                    alignment: .topLeft,
                                                    child: Text(
                                                      'Review',
                                                      style: TextStyle(
                                                        fontWeight: .bold,
                                                        color: Colors.black,
                                                        fontSize: 20,
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color: Colors.black,
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        '(4.0)',
                                                        style: TextStyle(
                                                          fontWeight: .bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    children: [
                                                      Container(
                                                        width: 106,
                                                        height: 40,
                                                        decoration: BoxDecoration(
                                                          color: Colors
                                                              .grey
                                                              .shade300,
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                15,
                                                              ),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              .center,
                                                          children: [
                                                            IconButton(
                                                              onPressed: () {
                                                                log(
                                                                  'Remove Item',
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .remove_circle,
                                                                color: Colors
                                                                    .grey
                                                                    .shade500,
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            Text(
                                                              '1',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    .bold,
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            IconButton(
                                                              onPressed: () {
                                                                log('Add Item');
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .add_circle,
                                                                color: Colors
                                                                    .deepPurple,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        r'20.99$',
                                                        style: TextStyle(
                                                          color:
                                                              Colors.deepPurple,
                                                          fontWeight: .bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        .spaceBetween,
                                                    children: [
                                                      ElevatedButton(
                                                        onPressed: () {
                                                          log(
                                                            'Continue shopping',
                                                          );
                                                        },
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors
                                                                      .deepPurple,
                                                              minimumSize: Size(
                                                                200,
                                                                48,
                                                              ),
                                                            ),
                                                        child: Text(
                                                          "Continue shopping",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight: .bold,
                                                          ),
                                                        ),
                                                      ),
                                                      TextButton(
                                                        onPressed: () {
                                                          log('View cart');
                                                        },
                                                        child: Text(
                                                          'View cart',
                                                          style: TextStyle(
                                                            color: Colors
                                                                .deepPurple,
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
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    width: 127,
                                    height: 198,
                                    child: Column(
                                      children: [
                                        Image.asset(
                                          'Image/images/Top of week.2.png',
                                          width: 127,
                                          height: 150,
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 17,
                                          ),
                                          child: Text(
                                            'The Kite Runner',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: .bold,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 80,
                                          ),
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
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.white,
                                      isScrollControlled: true,
                                      showDragHandle: true,
                                      builder: (context) {
                                        return SingleChildScrollView(
                                          child: Container(
                                            height: 600,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                right: 15,
                                                left: 15,
                                                top: 10,
                                              ),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    width: 237,
                                                    height: 250,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadiusGeometry.circular(
                                                            20,
                                                          ),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                          'Image/images/Top of week.3.png',
                                                        ),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        .spaceBetween,
                                                    children: [
                                                      Text(
                                                        'The Kite Runner',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight: .bold,
                                                          fontSize: 20,
                                                        ),
                                                      ),
                                                      Icon(
                                                        Icons.favorite_rounded,
                                                        color:
                                                            Colors.deepPurple,
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Align(
                                                    alignment: .topLeft,
                                                    child: Image.asset(
                                                      'Image/images/Frame.png',
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Text(
                                                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.',
                                                    style: TextStyle(
                                                      color:
                                                          Colors.grey.shade500,
                                                    ),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Align(
                                                    alignment: .topLeft,
                                                    child: Text(
                                                      'Review',
                                                      style: TextStyle(
                                                        fontWeight: .bold,
                                                        color: Colors.black,
                                                        fontSize: 20,
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color:
                                                            Colors.yellowAccent,
                                                      ),
                                                      Icon(
                                                        Icons.star,
                                                        color: Colors.black,
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        '(4.0)',
                                                        style: TextStyle(
                                                          fontWeight: .bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    children: [
                                                      Container(
                                                        width: 106,
                                                        height: 40,
                                                        decoration: BoxDecoration(
                                                          color: Colors
                                                              .grey
                                                              .shade300,
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                15,
                                                              ),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              .center,
                                                          children: [
                                                            IconButton(
                                                              onPressed: () {
                                                                log(
                                                                  'Remove Item',
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .remove_circle,
                                                                color: Colors
                                                                    .grey
                                                                    .shade500,
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            Text(
                                                              '1',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    .bold,
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            IconButton(
                                                              onPressed: () {
                                                                log('Add Item');
                                                              },
                                                              icon: Icon(
                                                                Icons
                                                                    .add_circle,
                                                                color: Colors
                                                                    .deepPurple,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        r'14.99$',
                                                        style: TextStyle(
                                                          color:
                                                              Colors.deepPurple,
                                                          fontWeight: .bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 10),
                                                  Row(
                                                    mainAxisAlignment:
                                                        .spaceBetween,
                                                    children: [
                                                      ElevatedButton(
                                                        onPressed: () {
                                                          log(
                                                            'Continue shopping',
                                                          );
                                                        },
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors
                                                                      .deepPurple,
                                                              minimumSize: Size(
                                                                200,
                                                                48,
                                                              ),
                                                            ),
                                                        child: Text(
                                                          "Continue shopping",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight: .bold,
                                                          ),
                                                        ),
                                                      ),
                                                      TextButton(
                                                        onPressed: () {
                                                          log('View cart');
                                                        },
                                                        child: Text(
                                                          'View cart',
                                                          style: TextStyle(
                                                            color: Colors
                                                                .deepPurple,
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
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    width: 127,
                                    height: 198,
                                    child: Column(
                                      children: [
                                        Image.asset(
                                          'Image/images/Top of week.3.png',
                                          width: 127,
                                          height: 150,
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 17,
                                          ),
                                          child: Text(
                                            'The Kite Runner',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: .bold,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 80,
                                          ),
                                          child: Text(
                                            r'14.99$',
                                            style: TextStyle(
                                              color: Colors.deepPurple,
                                              fontWeight: .bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            'Best Vendors',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: .bold,
                              fontSize: 20,
                              fontStyle: .italic,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              log('See All');
                            },
                            child: Text(
                              'See all',
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: .bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Best Vendors.1.png',
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Best Vendors.2.png',
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Best Vendors.3.png',
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Best Vendors.4.png',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            'Authors',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: .bold,
                              fontSize: 20,
                              fontStyle: .italic,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              log('See All');
                            },
                            child: Text(
                              'See all',
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: .bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: .start,
                          children: [
                            Container(
                              width: 127,
                              height: 183,
                              decoration: BoxDecoration(),
                              child: Column(
                                children: [
                                  Image.asset('Image/images/Authers.1.png'),
                                  SizedBox(height: 5),
                                  Text(
                                    'John Freeman',
                                    style: TextStyle(
                                      fontStyle: .italic,
                                      fontWeight: .bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 60),
                                    child: Text(
                                      'Writer',
                                      style: TextStyle(color: Colors.grey[500]),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              width: 127,
                              height: 183,
                              decoration: BoxDecoration(),
                              child: Column(
                                children: [
                                  Image.asset('Image/images/Authers.2.png'),
                                  SizedBox(height: 5),
                                  Text(
                                    'Richard Perston',
                                    style: TextStyle(
                                      fontStyle: .italic,
                                      fontWeight: .bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 70),
                                    child: Text(
                                      'Writer',
                                      style: TextStyle(color: Colors.grey[500]),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              width: 127,
                              height: 183,
                              decoration: BoxDecoration(),
                              child: Column(
                                children: [
                                  Image.asset('Image/images/Authers.3.png'),
                                  SizedBox(height: 5),
                                  Text(
                                    'Abraham verghese',
                                    style: TextStyle(
                                      fontStyle: .italic,
                                      fontWeight: .bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 80),
                                    child: Text(
                                      'Writer',
                                      style: TextStyle(color: Colors.grey[500]),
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
            Container(
              width: .infinity,
              height: .infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              log('Search Botton');
                            },
                            icon: Icon(Icons.search, color: Colors.deepPurple),
                            iconSize: 30,
                          ),
                          Text(
                            'Category',
                            style: TextStyle(
                              fontWeight: .bold,
                              fontStyle: .italic,
                              color: Colors.deepPurple,
                              fontSize: 27,
                            ),
                            textAlign: .center,
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => NotificationScreen(),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.notifications_active_outlined,
                              color: Colors.deepPurple,
                            ),
                            iconSize: 25,
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      CustomTabSection(),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: .infinity,
              height: .infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Center(
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            'My Cart',
                            style: TextStyle(
                              color: Colors.deepPurple,
                              fontStyle: .italic,
                              fontWeight: .bold,
                              fontSize: 30,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => NotificationScreen(),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.notifications_active_outlined,
                              color: Colors.deepPurple,
                              size: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      width: .infinity,
                      height: 107,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(20),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                              width: 83,
                              height: 79,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(10),
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Category.1.png',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Text(
                                  "Regular Fit Slogan",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: .bold,
                                    fontStyle: .italic,
                                    fontSize: 11
                                  ),
                                ),
                                SizedBox(height: 30),
                                Padding(
                                  padding: const EdgeInsets.only(right: 50),
                                  child: Text(
                                    r'20.99 $',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Align(
                                alignment: .topRight,
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              Row(
                                mainAxisAlignment: .spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (cartList[0].numbers >= 1) {
                                          cartList[0].numbers--;
                                        }
                                      });
                                    },
                                    child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade200,
                                        ),
                                        borderRadius:
                                        BorderRadiusGeometry.circular(5),
                                      ),
                                      child: Align(
                                        alignment: .centerLeft,
                                        child: Icon(Icons.remove,size: 18,),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text('${cartList[0].numbers}'),
                                  SizedBox(width: 20),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        cartList[0].numbers++;
                                      });
                                    },
                                    child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade200,
                                        ),
                                        borderRadius:
                                        BorderRadiusGeometry.circular(5),
                                      ),
                                      child: Align(
                                        alignment: .centerLeft,
                                        child: Icon(Icons.add,size: 18,),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 107,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(20),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                              width: 83,
                              height: 79,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(10),
                                image: DecorationImage(
                                  image: AssetImage(
                                    'Image/images/Category.2.png',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Text(
                                  "where are you",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: .bold,
                                    fontStyle: .italic,
                                  ),
                                ),
                                SizedBox(height: 30),
                                Padding(
                                  padding: const EdgeInsets.only(right: 50),
                                  child: Text(
                                    r'27.12 $',
                                    style: TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Align(
                                alignment: .topRight,
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                ),
                              ),
                              SizedBox(height: 25),
                              Row(
                                mainAxisAlignment: .spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (cartList[1].numbers >= 1) {
                                          cartList[1].numbers--;
                                        }
                                      });
                                    },
                                    child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade200,
                                        ),
                                        borderRadius:
                                        BorderRadiusGeometry.circular(5),
                                      ),
                                      child: Align(
                                        alignment: .centerLeft,
                                        child: Icon(Icons.remove,size: 18,),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text('${cartList[1].numbers}'),
                                  SizedBox(width: 20),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        cartList[1].numbers++;
                                      });
                                    },
                                    child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade200,
                                        ),
                                        borderRadius:
                                        BorderRadiusGeometry.circular(5),
                                      ),
                                      child: Align(
                                        alignment: .centerLeft,
                                        child: Icon(Icons.add,size: 18,),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Sub-total',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: .bold,
                            fontStyle: .italic,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          ' \$${(calculate() ).toStringAsFixed(1)}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'VAT (%)',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: .bold,
                            fontStyle: .italic,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          r'0%0',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Shipping fee',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: .bold,
                            fontStyle: .italic,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          r'30 $',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: Colors.grey.shade200,
                      thickness: 2,
                      height: 30,
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: .bold,
                            fontStyle: .italic,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          ' \$${(calculate()+shippingFee).toStringAsFixed(2)}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 35),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        minimumSize: Size(341, 54),
                      ),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Align(
                            alignment: .center,
                            child: Text(
                              'Go To Checkout',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          Align(
                            alignment: .center,
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: .infinity,
              height: .infinity,
              color: Colors.white,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Profile',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: .bold,
                          fontStyle: .italic,
                          fontSize: 25,
                        ),
                      ),
                    ),

                    SizedBox(height: 5),
                    Divider(
                      color: Colors.grey.shade200,
                      thickness: 2,
                      height: 30,
                    ),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                image: DecorationImage(
                                  image: AssetImage('Image/images/Profile.png'),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'John Doe',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                  Text(
                                    '(+1) 234 567 890',
                                    style: TextStyle(
                                      color: Colors.grey[500],
                                      // fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
                                'Logout',
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontWeight: .bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Divider(
                      color: Colors.grey.shade200,
                      thickness: 2,
                      height: 30,
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                color: Colors.grey[100],
                              ),
                              child: Icon(
                                Icons.person_outline,
                                color: Colors.deepPurple,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'My Account',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.grey.shade500,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                color: Colors.grey.shade100,
                              ),
                              child: Icon(
                                Icons.location_on_outlined,
                                color: Colors.deepPurple,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'Address',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.grey.shade500,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                color: Colors.grey.shade100,
                              ),
                              child: Icon(
                                Icons.local_offer_outlined,
                                color: Colors.deepPurple,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'Offers & Promos',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.grey.shade500,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                color: Colors.grey.shade100,
                              ),
                              child: Icon(
                                Icons.favorite_border_outlined,
                                color: Colors.deepPurple,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'Your Favorites',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.grey.shade500,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                color: Colors.grey.shade100,
                              ),
                              child: Icon(
                                Icons.description_outlined,
                                color: Colors.deepPurple,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'Order History',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.grey.shade500,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: .infinity,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(70),
                                color: Colors.grey[100],
                              ),
                              child: Icon(Icons.chat, color: Colors.deepPurple),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 25),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'Help Center',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: Colors.grey.shade500,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
