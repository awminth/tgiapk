import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/index1.dart';
import 'package:carticket/model/loginmodel.dart';
import 'package:carticket/setting/network.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginDart extends StatefulWidget {
  const LoginDart({Key? key}) : super(key: key);

  @override
  State<LoginDart> createState() => _LoginDartState();
}

class _LoginDartState extends State<LoginDart> {
  final _formKey = GlobalKey<FormState>();
  final username = TextEditingController();
  final password = TextEditingController();
  late LoginModel _log;
  bool isPasswordVisible = true;

  Future login() async {
    EasyLoading.init();
    EasyLoading.show(status: "waiting...");
    var url = Uri.parse(Config.path + "login.php");
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'login',
          'username': username.text,
          'password': password.text
        }));
    var responseString = response.body;
    print(response.body);

    if (response.statusCode == 200) {
      EasyLoading.dismiss();
      var responseString = response.body;
      print(response.body);
      return LoginModel.fromJson(json.decode(responseString));
    } else {
      //print('error');
      return null;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    username.text = "one";
    password.text = "1";
  }

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(8.sp),
          child: Form(
            key: _formKey,
            child: ListView(children: [
              SizedBox(
                  height: 200.h,
                  width: double.infinity,
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: 200.0,
                      viewportFraction: 1.0, // Optional: make items take full width
                      enlargeCenterPage: false,
                      autoPlay: true),
                    items: [
                      AssetImage("assets/school1.jpg"),
                      AssetImage("assets/school2.jpg"),
                      AssetImage("assets/school3.jpg"),
                    ].map((imageAssest) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            margin: EdgeInsets.symmetric(horizontal: 5.0),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: imageAssest,
                                fit: BoxFit.cover),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10.0)),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  ),
              SizedBox(
                height: 20.h,
              ),
              Center(
                child: Text(
                  "Login",
                  style:
                      TextStyle(fontSize: 30.sp, fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: TextFormField(
                  controller: username,
                  decoration: InputDecoration(
                    //icon: const Icon(Icons.person),
                    prefixIcon: Icon(Icons.account_circle_sharp),
                    suffixIcon: username.text.isNotEmpty
                        ? Container(width: 0)
                        : IconButton(
                            icon: Icon(Icons.cancel),
                            onPressed: () => username.clear(),
                          ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r)),

                    hintText: 'Enter your user name',
                    labelText: 'User Name',
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter User Name';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: TextFormField(
                  obscureText: isPasswordVisible,
                  controller: password,
                  decoration: InputDecoration(
                    //icon: const Icon(Icons.person),
                    prefixIcon: Icon(Icons.key),
                    suffixIcon: IconButton(
                      icon: isPasswordVisible
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.visibility),
                      onPressed: () => setState(
                          () => isPasswordVisible = !isPasswordVisible),
                    ),
                    hintText: 'Enter Password',
                    labelText: 'Password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r)),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter password';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 100.w),
                child: MaterialButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final LoginModel log = await login();
                      setState(() {
                        _log = log;
                      });

                      if (_log != null) {
                        if (_log.status == true) {
                          SharedPreferences share =
                              await SharedPreferences.getInstance();
                          share.setString("aid", _log.aid!);
                          share.setString("message", _log.message!);
                          share.setString("password", _log.password!);
                          share.setString("username", _log.username!);
                          share.setString("studentid", _log.studentid!);
                          share.setString("loginid", _log.loginid!);

                          setState(() {
                            Config.pid = _log.aid!;
                            Config.name = _log.username!;
                          });

                          savelog("User Name " +
                              _log.username! +
                              " သည် Phone ဖြင့် Login ဝင်သွားသည်။");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => IndexDart1()),
                          );
                          showSnackBar(context, "Success Login");
                        }
                        if (_log.message == "UserName Incorrect") {
                          showSnackBar(context, "User Name Incorrect");
                        }
                        if (_log.message == "Incorrect password") {
                          showSnackBar(context, "Incorrect Password");
                        }
                      }
                    }
                  },
                  textColor: Colors.white,
                  color: bgcolor,
                  child: SizedBox(
                    width: double.infinity,
                    child: Text('Login',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 17.sp)),
                  ),
                  height: 45.h,
                  minWidth: 600.w,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.r))),
                ),
              ),
              SizedBox(
                height: 25.h,
              ),
              Center(
                  child: TextButton(
                      onPressed: () {
                        gotoPage(context, NetWorkDart());
                      },
                      child: Text('Network Config',
                          style: TextStyle(fontSize: 14.sp))))
            ]),
          ),
        ),
      ),
    );
  }
}
