class ProfileModel {
  Data? data;

  ProfileModel({this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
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

  Data(
      {this.aid,
      this.loginid,
      this.name,
      this.studentid,
      this.dob,
      this.age,
      this.nationality,
      this.religion,
      this.img,
      this.gender,
      this.fathername,
      this.fatherwork,
      this.mothername,
      this.motherwork});

  Data.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    name = json['name'];
    studentid = json['studentid'];
    dob = json['dob'];
    age = json['age'];
    nationality = json['nationality'];
    religion = json['religion'];
    img = json['img'];
    gender = json['gender'];
    fathername = json['fathername'];
    fatherwork = json['fatherwork'];
    mothername = json['mothername'];
    motherwork = json['motherwork'];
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
    data['img'] = this.img;
    data['gender'] = this.gender;
    data['fathername'] = this.fathername;
    data['fatherwork'] = this.fatherwork;
    data['mothername'] = this.mothername;
    data['motherwork'] = this.motherwork;
    return data;
  }
}
