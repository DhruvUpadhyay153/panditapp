import 'dart:async';


import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:panditapp/LoginScreen.dart';
import 'package:panditapp/RegisterScreen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2), () {

      Navigator.push(context,
          MaterialPageRoute(builder: (context) => registerscreen()));
      Get.snackbar('Welcome', 'Register Yourself',backgroundColor: Colors.orangeAccent);
    });
  }
  @override
  Widget build (BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.orange.shade200,
        body: Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(

                width: MediaQuery.of(context).size.width*.3,
                height: MediaQuery.of(context).size.height*.3,

                child: Center(

                  child: Image(image: AssetImage('images/swastik.png'),


                  ),
                )
            ),
            Column(//mainAxisAlignment: MainAxisAlignment.center,
              //crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: SizedBox(
                    width: 150,
                    child: DefaultTextStyle(
                      style: const TextStyle(
                        fontSize: 50.0,
                        fontFamily: 'Canterbury',
                      ),
                      child: AnimatedTextKit(
                        animatedTexts: [
                          ScaleAnimatedText('स्वागतम्',textStyle: TextStyle(color: Colors.white)),


                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )



          ],

        )
        )




    );


  }
}
