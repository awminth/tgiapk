import 'dart:convert';
import 'package:carticket/general/widget.dart';
import 'package:carticket/index1.dart';
import 'package:http/http.dart' as http;
import 'package:carticket/config.dart';
import 'package:carticket/model/profilemodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentProfile extends StatefulWidget {
  String? stuid;
  StudentProfile({Key? key, this.stuid}) : super(key: key);

  @override
  State<StudentProfile> createState() => _StudentProfileState();
}

class _StudentProfileState extends State<StudentProfile> {
  @override
  late ProfileModel _profile;

  Future<ProfileModel> showProfile() async {
    print(Config.studentid);
    var url = Uri.parse(Config.path + "studentprofile.php");
    var response = await http.post(url,
        body: jsonEncode({"action": "showprofile", "studentid": widget.stuid}));
    var jsonbody = response.body;
    ProfileModel res = ProfileModel.fromJson(json.decode(jsonbody));
    return res;
  }

  Widget build(BuildContext context) {
    Widget Show() {
      return FutureBuilder(
          future: showProfile(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              ProfileModel list = snapshot.data!;
              var img = '';
              var initialname = list.data!.name![0].toUpperCase();
              // if (list.data.img != null || list.data.img != "") {
              //   img = list.data.img;
              //   initialname = '';
              // }
              return Padding(
                padding: EdgeInsets.all(8.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                        child: Stack(children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(img),
                        child: Text(
                          initialname,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 20.sp),
                        ),
                        radius: 60.r,
                      ),
                      Positioned(
                        bottom: 8.sp,
                        right: 8.sp,
                        child: InkWell(
                          onTap: () {
                            // showModalBottomSheet(
                            //   context: context,
                            //   builder: ((builder) => bottonSheet()),
                            // );
                          },
                          child: Icon(
                            Icons.camera_alt,
                            color: Colors.grey[100],
                            size: 28.sp,
                          ),
                        ),
                      ),
                    ])),
                    SizedBox(
                      height: 20.sp,
                    ),
                    // Center(
                    //   child: MaterialButton(
                    //     onPressed: () async {},
                    //     textColor: Colors.white,
                    //     color: Colors.blue,
                    //     child: SizedBox(
                    //       width: 100.0,
                    //       child: Text(
                    //         'Edit Profile',
                    //         textAlign: TextAlign.center,
                    //       ),
                    //     ),
                    //     height: 45,
                    //     minWidth: 10,
                    //     shape: RoundedRectangleBorder(
                    //         borderRadius:
                    //             BorderRadius.all(Radius.circular(10))),
                    //   ),
                    // ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Name:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.0.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(list.data!.name!),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Father Name:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(list.data!.fathername!),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Mother Name:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(list.data!.mothername!),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Date Of Birth:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    // _patch == null ? Container() : Text(_patch.name),
                    list.data!.dob! == null
                        ? Container()
                        : Text(list.data!.dob!),

                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Age:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    //Text(list.data.phoneno),
                    // _patch == null ? Container() : Text(_patch.name),
                    list.data!.age! == null
                        ? Container()
                        : Text(list.data!.age!),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Gender:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    // Text(list.data.address),
                    list.data!.gender == null
                        ? Container()
                        : Text(list.data!.gender!),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Nationality:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    // Text(list.data.address),
                    list.data!.nationality == null
                        ? Container()
                        : Text(list.data!.nationality!),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                        height: 30.h,
                        child: Text(
                          'Religion',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        )),
                    SizedBox(
                      height: 10.h,
                    ),
                    // Text(list.data.address),
                    list.data!.religion == null
                        ? Container()
                        : Text(list.data!.religion!),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                ),
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          });
    }

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text('Profile'),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 20.sp),
          child: ListView(
            children: [
              //img(),
              SizedBox(
                height: 20.h,
              ),
              Show(),
            ],
          ),
        ));
  }

  // Widget uploadimage() {
  //   return Center(
  //     child: Stack(children: [
  //       CircleAvatar(
  //         radius: 60.0,
  //         backgroundImage: imageFile == null
  //             ? AssetImage('images/avater.jpg')
  //             : FileImage(File(imageFile.path)),
  //       ),
  //       Positioned(
  //         bottom: 5.0,
  //         right: 5.0,
  //         child: InkWell(
  //           onTap: () {
  //             showModalBottomSheet(
  //               context: context,
  //               builder: ((builder) => bottonSheet()),
  //             );
  //           },
  //           child: Icon(
  //             Icons.camera_alt,
  //             color: Colors.teal,
  //             size: 28.0,
  //           ),
  //         ),
  //       )
  //     ]),
  //   );
  // }

  // Widget bottonSheet() {
  //   return Container(
  //     height: 230.0,
  //     width: MediaQuery.of(context).size.width,
  //     margin: EdgeInsets.symmetric(
  //       horizontal: 20,
  //       vertical: 20,
  //     ),
  //     child: Column(
  //       children: [
  //         Text(
  //           "Choose Option",
  //           style: TextStyle(
  //             color: Colors.purpleAccent,
  //             fontSize: 20.0,
  //           ),
  //         ),
  //         SizedBox(
  //           height: 20,
  //         ),
  //         Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             Padding(
  //               padding: const EdgeInsets.all(5.0),
  //               child: TextButton.icon(
  //                 onPressed: () {
  //                   chooseImage(ImageSource.camera);
  //                   //Navigator.of(context).pop();
  //                 },
  //                 icon: Icon(
  //                   Icons.camera,
  //                   color: Colors.purpleAccent,
  //                 ),
  //                 label: Text("Camera"),
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(5.0),
  //               child: TextButton.icon(
  //                 onPressed: () {
  //                   chooseImage(ImageSource.gallery);
  //                   //Navigator.of(context).pop();
  //                 },
  //                 icon: Icon(
  //                   Icons.image,
  //                   color: Colors.purpleAccent,
  //                 ),
  //                 label: Text("Gallery"),
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(5.0),
  //               child: TextButton.icon(
  //                 onPressed: () {
  //                   //print(id);
  //                   setState(() {
  //                     Navigator.of(context).pop();
  //                   });
  //                 },
  //                 icon: Icon(
  //                   Icons.cancel,
  //                   color: Colors.purpleAccent,
  //                 ),
  //                 label: Text("Cancel"),
  //               ),
  //             ),
  //           ],
  //         )
  //       ],
  //     ),
  //   );
  // }
}
