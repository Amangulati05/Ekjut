import 'package:flutter/material.dart';
import 'package:login_backend/widget/sign_in.dart';
import 'package:login_backend/widget/sign_up.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

// ignore: camel_case_types
class _RegisterPageState extends State<RegisterPage>
    with SingleTickerProviderStateMixin {
  Color colorstheme = Colors.green;
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this, initialIndex: 0)
      ..addListener(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    double h = size.height;
    double w = size.width;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SingleChildScrollView(
        child: Container(
          height: h * 0.8,
          margin: EdgeInsets.only(top: h * 0.3),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(35),
              topRight: Radius.circular(35),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey[300]),
                child: TabBar(
                  isScrollable: true,
                  indicatorPadding: const EdgeInsets.all(10),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black,
                  labelStyle: const TextStyle(fontSize: 30),
                  labelPadding:
                  const EdgeInsets.only(left: 35, right: 35, top: 15, bottom: 15),
                  indicator: BoxDecoration(
                      color: colorstheme,
                      borderRadius: BorderRadius.circular(10)),
                  controller: _tabController,
                  tabs: const [
                    Text('Sign Up'),
                    Text('Sign In'),
                  ],
                ),
              ),
              SizedBox(
                height: 500,
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    SignUp(),
                    SignIn()
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

