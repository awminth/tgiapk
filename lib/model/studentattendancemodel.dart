import 'dart:convert';

AttendanceModel attendanceDataFromJson(String str) =>
    AttendanceModel.fromJson(json.decode(str));

String attendanceDataToJson(AttendanceModel data) => json.encode(data.toJson());

class AttendanceModel {
  int? total;
  List<AttendanceData>? data;

  AttendanceModel({this.total, this.data});

  AttendanceModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <AttendanceData>[];
      json['data'].forEach((v) {
        data!.add(new AttendanceData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttendanceData {
  String? aid;
  String? loginid;
  String? earstudentid;
  String? earyearid;
  String? gradeid;
  String? attendancedate;
  String? date;
  String? status;
  String? rmk;
  String? gradename;
  String? studentname;

  AttendanceData(
      {this.aid,
      this.loginid,
      this.earstudentid,
      this.earyearid,
      this.gradeid,
      this.attendancedate,
      this.date,
      this.status,
      this.rmk,
      this.gradename,
      this.studentname});

  AttendanceData.fromJson(Map<String?, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    earstudentid = json['earstudentid'];
    earyearid = json['earyearid'];
    gradeid = json['gradeid'];
    attendancedate = json['attendancedate'];
    date = json['date'];
    status = json['status'];
    rmk = json['rmk'];
    gradename = json['gradename'];
    studentname = json['studentname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['earstudentid'] = this.earstudentid;
    data['earyearid'] = this.earyearid;
    data['gradeid'] = this.gradeid;
    data['attendancedate'] = this.attendancedate;
    data['date'] = this.date;
    data['status'] = this.status;
    data['rmk'] = this.rmk;
    data['studentname'] = this.studentname;
    data['gradename'] = this.gradename;
    return data;
  }
}
