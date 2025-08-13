import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NetWorkDart extends StatefulWidget {
  NetWorkDart({Key? key}) : super(key: key);

  _NetWorkDartState createState() => _NetWorkDartState();
}

class _NetWorkDartState extends State<NetWorkDart> {
  final _formKey = GlobalKey<FormState>();
  final txtip = TextEditingController();
  final txtport = TextEditingController();
  final txtusername = TextEditingController();

  Future getsharePreference() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    var obtusername = sharedPreferences.getString('name');
    setState(() {
      txtusername.text = obtusername!;
      Config.name = obtusername;
    });
    print(obtusername);
    // print(Config.psw);
  }

  @override
  @override
  void initState() {
    super.initState();
    txtip.text = "192.168.8.110";
    txtport.text = "80";
    getsharePreference();
  }

  Widget build(BuildContext context) {
    Future chkConnection() async {
      var path = "http://" + txtip.text + ":" + txtport.text + "/posapi/";

      setState(() {
        Config.path = path;
        print(Config.path);
      });
      savelog("Network Connection Change");

      showSnackBar(context, "Change Connection Success.");
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Network Configuration'),
        backgroundColor: bgcolor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    height: 30.h,
                  ),
                  Text(
                    "ကျေးဇူးပြုပြီး Connection စစ်ဆေးပေးပါ။",
                    style: TextStyle(
                        color: Color.fromRGBO(49, 39, 79, 1),
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Container(
                    child: Column(children: <Widget>[
                      TextFormField(
                        controller: txtip,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'IP Address',
                          prefixIcon: Icon(
                            Icons.connect_without_contact,
                            color: bgcolor,
                          ),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Theme.of(context).primaryColor,
                              ),
                              borderRadius: BorderRadius.circular(20.r)),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter ip address';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                    ]),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    child: Column(children: <Widget>[
                      TextFormField(
                        controller: txtport,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Port Number',
                          prefixIcon: Icon(
                            Icons.confirmation_number,
                            color: bgcolor,
                          ),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Theme.of(context).primaryColor,
                              ),
                              borderRadius: BorderRadius.circular(20.r)),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter port number';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                    ]),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  InkWell(
                    onTap: () {
                      if (txtusername.text == null ||
                          txtip.text == "" ||
                          txtport.text == "" ||
                          txtip.text == null ||
                          txtport.text == "") {
                      } else {
                        chkConnection();
                      }
                    },
                    child: Container(
                      height: 50.h,
                      margin: EdgeInsets.symmetric(horizontal: 60.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50.r),
                        color: bgcolor,
                      ),
                      child: Center(
                        child: Text(
                          "စစ်ဆေးမည်",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
