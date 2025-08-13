import 'dart:convert';
import 'package:carticket/account/login.dart';
import 'package:carticket/general/widget.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;
import 'package:carticket/config.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage();

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  GlobalKey<FormState> _formkey = GlobalKey();
  final TextEditingController oldpassword = TextEditingController();
  final TextEditingController newpassword = TextEditingController();
  final TextEditingController confirmedpassword = TextEditingController();

  Future<int> update() async {
    EasyLoading.show(status: 'loading....');
    var url = Uri.parse(Config.path + 'changepwd.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'changepwd',
          'aid': Config.pid,
          'oldpassword': oldpassword.text,
          'newpassword': newpassword.text,
        }));

    if (response.body == 'success') {
      EasyLoading.dismiss();
      logoutFun();
      return 1;
    } else if (response.body == 'duplicate') {
      EasyLoading.dismiss();
      return 2;
    } else {
      EasyLoading.dismiss();
      return 0;
    }
  }

  void logoutFun() async {
    if (Config.pid != null) {
      savelog(Config.name + " သည် Phone ဖြင့် Password change သွားသည်");

      final SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      sharedPreferences.remove('aid');
      sharedPreferences.remove("password");
      sharedPreferences.remove("message");
      sharedPreferences.remove("loginid");
      sharedPreferences.remove("studentid");
      setState(() {
        Config.pid = "";
        Config.psw = "";
        Config.name = "";
        Config.email = "";
        Config.loginid = "";
        Config.studentid = "";
      });
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => LoginDart()));
    } else {
      showAlertDialog(context, "Alert", "Please First Login");
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    oldpassword.text = Config.psw;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ပြင်ဆင်ရန်"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(8.w),
        child: Form(
          key: _formkey,
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: ListView(
              children: [
                TextFormField(
                  controller: oldpassword,
                  obscureText: true,
                  decoration: const InputDecoration(
                    //icon: const Icon(Icons.person),

                    labelText: 'Old Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Old Password';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 15.h,
                ),
                TextFormField(
                  keyboardAppearance: Brightness.dark,
                  keyboardType: TextInputType.number,
                  controller: newpassword,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'New Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'New Password';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 15.h,
                ),
                TextFormField(
                  keyboardAppearance: Brightness.dark,
                  controller: confirmedpassword,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirmed Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Confirmed Password';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 15.h,
                ),
                MaterialButton(
                  onPressed: () {
                    if (_formkey.currentState!.validate()) {
                      if (confirmedpassword.text != newpassword.text) {
                        showAlertDialog(
                            context, "Error", "Passwords must be same");
                      } else {
                        update();
                      }
                    }
                  },
                  textColor: Colors.white,
                  color: bgcolor,
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Update',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  height: 45.h,
                  minWidth: 600.w,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.r))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
