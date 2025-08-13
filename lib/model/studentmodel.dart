import 'dart:convert';

StudentModel studentDataFromJson(String str) =>
    StudentModel.fromJson(json.decode(str));

String studentDataToJson(StudentModel data) => json.encode(data.toJson());

class StudentModel {
  List<StudentData>? data;

  StudentModel({this.data});

  StudentModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <StudentData>[];
      json['data'].forEach((v) {
        data!.add(new StudentData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StudentData {
  String? aid;
  String? loginid;
  String? name;
  String? studentid;
  String? dob;
  String? age;
  String? nationality;
  String? religion;
  String? fathername;
  String? fatherwork;
  String? mothername;
  String? motherwork;
  String? img;
  String? gender;

  StudentData(
      {this.aid,
      this.loginid,
      this.name,
      this.studentid,
      this.dob,
      this.age,
      this.nationality,
      this.religion,
      this.fathername,
      this.fatherwork,
      this.mothername,
      this.motherwork,
      this.img,
      this.gender});

  StudentData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    name = json['name'];
    studentid = json['studentid'];
    dob = json['dob'];
    age = json['age'];
    nationality = json['nationality'];
    religion = json['religion'];
    fathername = json['fathername'];
    fatherwork = json['fatherwork'];
    mothername = json['mothername'];
    motherwork = json['motherwork'];
    img = json['img'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['name'] = this.name;
    data['studentid'] = this.studentid;
    data['dob'] = this.dob;
    data['age'] = this.age;
    data['nationality'] = this.nationality;
    data['religion'] = this.religion;
    data['fathername'] = this.fathername;
    data['fatherwork'] = this.fatherwork;
    data['mothername'] = this.mothername;
    data['motherwork'] = this.motherwork;
    data['img'] = this.img;
    data['gender'] = this.gender;
    return data;
  }
}
