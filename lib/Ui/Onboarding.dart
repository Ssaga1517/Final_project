import 'package:dots_indicator/dots_indicator.dart';
import 'package:final_project/Ui/LogInScreen.dart';
import 'package:flutter/material.dart';
import '../logic/list_onboarding.dart';



class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {

  int currentIndex = 0;
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              Align(
                alignment: .topLeft,
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                      (routes) => false,
                    );
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .bold,
                      color: Colors.deepPurple,
                      fontStyle: .italic,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 320,
                width: 320,
                child: PageView.builder(
                  onPageChanged: (val) {
                    setState(() {
                      currentIndex = val;
                    });
                  },
                  controller: _controller,
                  itemCount: dataList.length,
                  itemBuilder: (context, index) {
                    final item = dataList[index];
                    return Image.asset(item.imageUrl);
                  },
                ),
              ),
              SizedBox(height: 10),
              DotsIndicator(
                dotsCount: dataList.length,
                position: currentIndex.toDouble(),
                decorator: DotsDecorator(
                  color: Colors.grey,
                  activeColor: Colors.deepPurple,
                ),
              ),
              Center(
                child: Column(
                  children: [
                    Text(
                      dataList[currentIndex].title,
                      style: TextStyle(
                        fontWeight: .bold,
                        color: Colors.black,
                        fontSize: 30,
                      ),
                      textAlign: .center,
                    ),
                    Text(
                      dataList[currentIndex].description,
                      style: TextStyle(color: Colors.grey),
                      textAlign: .center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 35),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  minimumSize: Size(327, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(25),
                  ),
                ),
                onPressed: () {
                  if (currentIndex < dataList.length - 1) {
                    _controller.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                  } else {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                      (routes) => false,
                    );
                  }
                },
                child: Text(
                  currentIndex != 2 ? "Continue" : "Get Started",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
