import 'package:flutter/material.dart';
import 'package:food_delivery_app/screens/welcome_screen.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
  void initState() {
    super.initState();
    goWelcomePage();
  }

  void goWelcomePage() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WelcomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Background image
          Image.asset(
            "assets/images/background_loading_screen.PNG",
            width: media.width,
            height: media.height,
            fit: BoxFit.cover,
          ),

          // Logo
          Image.asset(
            "assets/images/loading_logo.PNG",
            width: media.width * 0.8,
            height: media.width * 0.8,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
