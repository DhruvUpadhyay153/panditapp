import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:panditapp/LoginScreen.dart';

class registerscreen extends StatefulWidget {
  const registerscreen({super.key});

  @override
  State<registerscreen> createState() => _registerscreenState();
}

class _registerscreenState extends State<registerscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset:
            true, // Yeh ensure karega ki keyboard ke open hone par UI adjust ho jaye

        appBar: AppBar(
          backgroundColor: Colors.orangeAccent,
            title: Center(
                child: Text(
              'TULSI(POOJA FOR EVERYONE)',
              style: TextStyle(color: Colors.white,fontSize: 20),
            )),
            automaticallyImplyLeading: false,// yeh jo automatic back jaane wala icon aata ha aapbar pr usko hatata ha
            actions: [
              IconButton(
                  onPressed: () {
                    Get.bottomSheet(
                        backgroundColor: Colors.orangeAccent,
                        Column(
                          children: [
                            ListTile(
                              leading: Icon(Icons.light_mode),
                              title: Text('Light mode'),
                              onTap: () {
                                //Get.changeThemeMode(ThemeMode.system);
                                Get.changeTheme(ThemeData.light());
                              },
                            ),
                            ListTile(
                              leading: Icon(Icons.dark_mode),
                              title: Text('Dark mode'),
                              onTap: () {
                                // Get.changeThemeMode(ThemeMode.system);
                                Get.changeTheme(ThemeData.dark());
                              },
                            )
                          ],
                        ));
                  },
                  icon: Icon(Icons.color_lens)),
            ]),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: SafeArea(
              child: Column(
            children: [
               SizedBox(
                 height: MediaQuery.of(context).size.height*.05,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    child: Center(
                      child: CircleAvatar(
                        backgroundImage: AssetImage('images/pandit.webp'),
                        radius: 40,
                      ),
                    ),
                  ),
                   SizedBox(
                     width: MediaQuery.of(context).size.width*.02,
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'PANDIT JI',
                          style: TextStyle(
                              fontSize: 30, fontFamily: 'Rubik Medium'),
                        ),
                      ),
                      Text(
                        'APP',
                        style: TextStyle(
                            fontSize: 30,
                            fontFamily: 'Rubik Medium',
                            color: Colors.orange),
                      )
                    ],
                  ),
                ],
              ),
               SizedBox(
                 height: MediaQuery.of(context).size.height*.04,
              ),
              const Center(
                  child: Text(
                'REGISTER',
                style: TextStyle(
                    fontSize: 40,
                    fontFamily: 'Rubik Medium',
                    color: Colors.black87),
              )),
               SizedBox(
                 height: MediaQuery.of(context).size.height*.02,
              ),
              const Center(
                  child: Text('Welcome Please Register Yourself',
                      style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Rubik Regular',
                          color: Colors.black87))),
               SizedBox(
                 height: MediaQuery.of(context).size.height*.04,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                      hintText: 'Full Name',
                      filled: true,
                      //  prefixIcon: const Icon(Icons.),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      )),
                ),
              ),
               SizedBox(
                 height: MediaQuery.of(context).size.height*.02,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                      hintText: 'Phone Number',
                      filled: true,
                      // prefixIcon: const Icon(Icons.phone),
                      //suffixIcon: Icon(Icons.visibility_off),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      )),
                ),
              ),

               SizedBox(
                 height: MediaQuery.of(context).size.height*.02,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30),
                child: TextFormField(
                  decoration: InputDecoration(
                      hintText: 'OTP',
                      filled: true,
                      // prefixIcon: const Icon(Icons.),
                      // suffixIcon: Icon(Icons.visibility_off),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      )),
                ),
              ),
              // const SizedBox(
              // height: 10,
              //),
              //const Center(
              //  child: Text('Forgot Password ?',
              //    style: TextStyle(
              //      fontSize: 18,
              //    fontFamily: 'Rubik Regular',
              //  color: Colors.black87))),
               SizedBox(
                 height: MediaQuery.of(context).size.height*.12,
              ),
              Container(
                height: MediaQuery.of(context).size.height*.06,
                width:  MediaQuery.of(context).size.width*.8,
                decoration: BoxDecoration(
                  color: Colors.orangeAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                    child: Text(
                  'Register',
                  style: TextStyle(
                      fontSize: 30,
                      fontFamily: 'rubik_regular',
                      color: Colors.white),
                )),
              ),
               SizedBox(
                 height: MediaQuery.of(context).size.height*.02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(' Already have a account  ',
                      style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Rubik Regular',
                          color: Colors.black87)),
                  TextButton(
                      onPressed: () {
                        Get.to(Loginscreen());
                        Get.snackbar('Welcome', 'Login In',backgroundColor: Colors.orangeAccent);
                       // Navigator.push(
                         //   context,
                           //MaterialPageRoute(
                              //  builder: (context) => HomeScreen()));
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.orangeAccent,
                            decoration: TextDecoration.underline,
                            fontFamily: 'Rubik Regular'),
                      ))
                ],
              )
            ],
          )),
        ));
  }
}
