import 'package:flutter/material.dart';
import 'package:task/HomeDrawer.dart';
import 'package:task/Register.dart';
import 'package:task/SignIn.dart';
import 'package:task/home.dart';
import 'package:task/plans.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'homescreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget selectedPage = Home(
    onViewPlans: () {},
    onGetStarted: () {},
  );

  @override
  void initState() {
    super.initState();
    selectedPage = Home(
      onViewPlans: () {
        setState(() {
          selectedPage = Plans();
        });
      },
      onGetStarted: () {
        setState(() {
          selectedPage = const Register(); // تغيير لـ Register
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
        shape: const Border(
            bottom: BorderSide(
              color: Colors.black12,
              width: 1.5,
            )),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.group,
              color: Colors.deepPurpleAccent,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              'Member Management',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      drawer: HomeDrawer(DrawerClick),
      body: selectedPage,
    );
  }

  void DrawerClick(MenuItem item) {
    Navigator.pop(context);
    switch (item) {
      case MenuItem.home:
        {
          selectedPage = Home(
            onViewPlans: () {
              setState(() {
                selectedPage = Plans();
              });
            },
            onGetStarted: () {
              setState(() {
                selectedPage = const Register();
              });
            },
          );
        }
      case MenuItem.plans:
        {
          selectedPage = Plans();
        }
      case MenuItem.register: // دعم Register في الـ Drawer
        {
          selectedPage = const Register();
        }
      case MenuItem.signin:
        {
          selectedPage = const SignIn();
        }
      case MenuItem.viewPlan:
        {
          selectedPage = Plans(); // لو عايزة ViewPlan مختلفة، غيّري هنا
        }
    }
    setState(() {});
  }
}