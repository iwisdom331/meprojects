import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trademore_app/widgets.dart/auth_textformfield.dart';
//import 'package:trademore_app/Screens/home.dart';
import 'package:trademore_app/widgets.dart/helper.dart';
import 'package:trademore_app/widgets.dart/mytext.dart';
import 'package:trademore_app/widgets.dart/socialsbutton.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  var selected = 'Login';
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  var _enteredPassword = '';
  var _enteredEmail = '';
  final _firebase = FirebaseAuth.instance;

  void _submitForm() async {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      return;
    }

    _formKey.currentState!.save;
    if (selected == 'Login') {
    } else {
      try {
        final userCredentials = await _firebase.createUserWithEmailAndPassword(
            email: _enteredEmail, password: _enteredPassword);
        print(userCredentials);
      } on FirebaseAuthException catch (error) {
        if (error.code == 'email-already-in-use') {
          return null;
        }
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.message ?? 'Authentication Failed'),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _confirmPasswordController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),
      body: Stack(
        children: [
          Image.asset(
            'assets/image/mask_group.png',
            width: screenWidth,
            fit: BoxFit.fitWidth,
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.symmetric(horizontal: 28),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(43),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xffBEB5E1).withOpacity(.3),
                            offset: const Offset(0, 10),
                            blurRadius: 15,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            SizedBox(
                              height: Helper.getHeight(62, context),
                            ),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 27),
                                  child: Material(
                                    elevation: 20,
                                    shadowColor: const Color(0xff8163D3)
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: Helper.getWidth(304, context),
                                      height: 44,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white,
                                        border: Border.all(
                                          width: 1.5,
                                          color: const Color(0xffEAEAF5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                AnimatedPositioned(
                                  left: selected == 'Login'
                                      ? 0
                                      : Helper.getWidth(141 + 15.5, context),
                                  duration: const Duration(milliseconds: 200),
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        right: 27, left: 30, bottom: 0.5),
                                    decoration: BoxDecoration(
                                      color: const Color(0xffED3237),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    width: Helper.getWidth(141 - 15.5, context),
                                    height: 39,
                                  ),
                                ),
                                Positioned.fill(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          selected = 'Login';
                                          setState(() {});
                                        },
                                        behavior: HitTestBehavior.opaque,
                                        child: MyText(
                                          text: 'Log In',
                                          color: selected == 'Login'
                                              ? Colors.white
                                              : const Color(0xffFE7940),
                                          fontSize: 14,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          selected = 'Sign Up';
                                          setState(() {});
                                        },
                                        behavior: HitTestBehavior.opaque,
                                        child: MyText(
                                          text: 'Sign Up',
                                          color: selected == 'Sign Up'
                                              ? Colors.white
                                              : const Color(0xffFE7940),
                                          fontSize: 14,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Helper.getHeight(41, context),
                            ),
                            AuthTextFormField(
                              hintText: 'Enter email',
                              isPassword: false,
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || !value.contains('@')) {
                                  return 'Please enter your email ';
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _enteredEmail = value!;
                              },
                            ),
                            SizedBox(
                              height: Helper.getHeight(30, context),
                            ),
                            AuthTextFormField(
                                hintText: 'Password',
                                isPassword: true,
                                keyboardType: TextInputType.text,
                                controller: _passwordController,
                                validator: (value) {
                                  if (value == null ||
                                      value.trim().length < 6) {
                                    return 'Password must be atleast 6 characters long ';
                                  }
                                  return null;
                                },
                                onSaved: (value) {
                                  _enteredPassword = value!;
                                }),
                            if (selected == 'Sign Up')
                              SizedBox(
                                height: Helper.getHeight(13, context),
                              ),
                            if (selected != 'Sign Up')
                              const Padding(
                                padding: EdgeInsets.only(right: 40),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    MyText(
                                      text: 'Forgot Password?',
                                      fontSize: 8,
                                      color: Color(0xffA8A7A7),
                                    ),
                                  ],
                                ),
                              ),
                            if (selected == 'Sign Up')
                              SizedBox(
                                height: Helper.getHeight(24, context),
                              ),
                            if (selected == 'Sign Up')
                              AuthTextFormField(
                                hintText: 'Confirm Password',
                                isPassword: true,
                                controller: _confirmPasswordController,
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value == null ||
                                      value.trim().length < 6) {
                                    return 'Password must be atleast 6 characters long ';
                                  }
                                  return null;
                                },
                              ),
                            SizedBox(
                              height: Helper.getHeight(54, context),
                            ),
                            GestureDetector(
                              onTap: _submitForm,
                              behavior: HitTestBehavior.opaque,
                              child: Material(
                                elevation: 20,
                                shadowColor:
                                    const Color(0xff8163D3).withOpacity(0.25),
                                borderRadius: BorderRadius.circular(20.5),
                                child: Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.5),
                                    color: const Color(0xffFE4040),
                                  ),
                                  height: 41,
                                  width: Helper.getWidth(277, context),
                                  child: MyText(
                                    text: selected == 'Login'
                                        ? 'Login'
                                        : 'Sign Up',
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Helper.getHeight(28, context),
                            ),
                            MyText(
                              text: 'OR',
                              fontSize: 12,
                              color: const Color(0xffA8A7A7).withOpacity(0.7),
                              fontWeight: FontWeight.normal,
                            ),
                            const SizedBox(height: 17.06),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SocialsButton(
                                    imagePath: 'assets/image/Group 1.png',
                                    onTap: () {}),
                                SizedBox(
                                  width: Helper.getWidth(11.17, context),
                                ),
                                SocialsButton(
                                    imagePath: 'assets/image/twitter.png',
                                    onTap: () {}),
                                SizedBox(
                                  width: Helper.getWidth(11.17, context),
                                ),
                                SocialsButton(
                                    imagePath: 'assets/image/Vector.png',
                                    onTap: () {}),
                                SizedBox(
                                  width: Helper.getWidth(11.17, context),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Helper.getHeight(53.06, context),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
