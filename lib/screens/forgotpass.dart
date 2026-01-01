import 'package:flutter/material.dart';

import 'api.dart';

class ForgotPass extends StatefulWidget {
  const ForgotPass({super.key});

  @override
  State<ForgotPass> createState() => _ForgotPassState();
}

class _ForgotPassState extends State<ForgotPass> {
  TextEditingController userpass = TextEditingController();
  final validate = GlobalKey<FormState>();

  bool password = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.orange),
      ),
      body: Form(
        key: validate,
        child: SafeArea(
          child: ListView(
            children: [
              SizedBox(
                height: 200,
                child: Image.asset('assets/png_images/forgotpass.png'),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    right: 20.0, left: 20.0, bottom: 20.0),
                child: Text(
                  'Receive in email to latest your password',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20.0, color: Colors.grey),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
                child: TextFormField(
                  obscureText: password,
                  maxLength: 6,
                  keyboardType: TextInputType.text,
                  controller: userpass,
                  validator: (password) {
                    if (password!.isEmpty && password != null) {
                      return 'Please enter your password';
                    }
                  },
                  cursorColor: Colors.orange,
                  decoration: InputDecoration(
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
                    hintText: 'Please enter your password',
                    labelText: 'user password',
                    labelStyle: TextStyle(color: Colors.orange),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 20.0, right: 20.0, left: 20.0, bottom: 10.0),
                child: SizedBox(
                  height: 50.0,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0))),
                    onPressed: () {
                      if (validate.currentState!.validate()) {}
                    },
                    child: Text(
                      'Confirm',
                      style: TextStyle(fontSize: 20.0),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Check API',
                      style: TextStyle(fontSize: 15.0, color: Colors.blue),
                    ),
                    IconButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (BuildContext) {
                            return ApiCalling();
                          }));
                        },
                        icon: Icon(
                          Icons.arrow_forward,
                          color: Colors.orange,
                        ))
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
