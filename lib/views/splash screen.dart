import 'package:app_2/utills/conponents/text_widgets/textsmall.dart';
import 'package:app_2/utills/conponents/text_widgets/textwidget.dart';
import 'package:app_2/utills/constant/appcolor.dart';
import 'package:app_2/views/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    splash();
  }
splash() async {
    await Future.delayed(Duration(seconds: 3));
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => HomeScreen()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1A0B2E), // deep purple (top)
                Color(0xFF0B0C2A), // dark mid
                Color(0xFF0D1F4B), // blue transition
                Color(0xFF123A6F), // deep blue (bottom)
              ],
            )),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image(image: AssetImage('assets/Hero.png'),color:Color(0xffD2BBFF) ,),
            ),
            Textwidget(text: 'LUMINA'),
            SizedBox(height:10,),
            Textsmallwidget(text: 'AETHER QUOTES GENERATOR',size:13 ,)
          ],
        ),
      ),
    );
  }
}
