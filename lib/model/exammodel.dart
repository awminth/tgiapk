import 'dart:convert';

ExamModel examDataFromJson(String str) => ExamModel.fromJson(json.decode(str));

String examDataToJson(ExamModel data) => json.encode(data.toJson());

class ExamModel {
  int? total;
  List<ExamData>? data;

  ExamModel({this.total, this.data});

  ExamModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <ExamData>[];
      json['data'].forEach((v) {
        data!.add(new ExamData.fromJson(v));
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

class ExamData {
  String? aid;
  String? loginid;
  String? earstudentid;
  String? examtypeid;
  String? subjectid;
  String? paymark;
  String? getmark;
  String? result;
  String? d;
  String? date;
  String? countexam;
  String? summark;
  String? examname;
  String? gname;

  ExamData(
      {this.aid,
      this.loginid,
      this.earstudentid,
      this.examtypeid,
      this.subjectid,
      this.paymark,
      this.getmark,
      this.result,
      this.d,
      this.date,
      this.countexam,
      this.summark,
      this.examname,
      this.gname});

  ExamData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    earstudentid = json['earstudentid'];
    examtypeid = json['examtypeid'];
    subjectid = json['subjectid'];
    paymark = json['paymark'];
    getmark = json['getmark'];
    result = json['result'];
    d = json['d'];
    date = json['date'];
    countexam = json['countexam'];
    summark = json['summark'];
    examname = json['examname'];
    gname = json['gname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['earstudentid'] = this.earstudentid;
    data['examtypeid'] = this.examtypeid;
    data['subjectid'] = this.subjectid;
    data['paymark'] = this.paymark;
    data['getmark'] = this.getmark;
    data['result'] = this.result;
    data['d'] = this.d;
    data['date'] = this.date;
    data['countexam'] = this.countexam;
    data['summark'] = this.summark;
    data['examname'] = this.examname;
    data['gname'] = this.gname;
    return data;
  }
}
