import 'package:email/screens/signup.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'forgotpass.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  bool password = true;

  final validate = GlobalKey<FormState>();
  TextEditingController username = TextEditingController();
  TextEditingController userpass = TextEditingController();

  String checkName = '';
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      checkName = prefs.getString('username') ?? 'No data';
      print(checkName);
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: validate,
          child: ListView(
            children: [
              SizedBox(
                height: 250,
                child: Image.asset('assets/png_images/signin.png'),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  right: 20.0,
                  left: 20.0,
                ),
                child: Text(
                  'Sign In $checkName',
                  style: TextStyle(fontSize: 20.0, color: Colors.grey),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 20.0,
                  right: 20.0,
                  left: 20.0,
                ),
                child: TextFormField(
                  controller: username,
                  validator: (validname) {
                    if (validname!.isEmpty && validname != null) {
                      return 'Please Enter Your Name';
                    }
                  },
                  cursorColor: Colors.orange,
                  decoration: InputDecoration(
                      // floatingLabelBehavior: FloatingLabelBehavior.never,

                      labelText: 'user name',
                      labelStyle: TextStyle(color: Colors.orange),
                      hintText: 'Enter your name',
                      prefixIcon: Icon(
                        Icons.person,
                        color: Colors.grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.grey),
                      )),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 20.0,
                  right: 20.0,
                  left: 20.0,
                ),
                child: TextFormField(
                  controller: userpass,
                  validator: (validpass) {
                    if (validpass!.isEmpty && validate != null) {
                      return 'Please Enter Your password';
                    }
                  },
                  obscureText: password,
                  cursorColor: Colors.orange,
                  decoration: InputDecoration(
                      labelText: 'password',
                      labelStyle: TextStyle(color: Colors.orange),
                      hintText: 'Enter your Password',
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            password = !password;
                          });
                        },
                        icon: password
                            ? Icon(
                                Icons.visibility,
                                color: Colors.grey,
                              )
                            : Icon(
                                Icons.visibility_off,
                                color: Colors.grey,
                              ),
                      ),
                      prefixIcon: Icon(
                        Icons.password,
                        color: Colors.grey,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.grey),
                      )),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 20.0, right: 20.0, left: 20.0, bottom: 10.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0))),
                  onPressed: () {
                    if (validate.currentState!.validate()) {}
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(fontSize: 20.0),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (BuildContext) {
                            return ForgotPass();
                          }));
                        },
                        child: Text('Forgot Password? '))
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('New User?'),
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SignUpPage()),
                        ).then((value) {
                          // reload SharedPreferences when back
                          loadData();
                        });
                      },
                      child: Text(
                        'Signup Now',
                        style: TextStyle(color: Colors.orange),
                      ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
