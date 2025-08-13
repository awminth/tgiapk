import 'dart:convert';

EarYearModel earyearDataFromJson(String str) =>
    EarYearModel.fromJson(json.decode(str));

String earyearDataToJson(EarYearModel data) => json.encode(data.toJson());

class EarYearModel {
  int? total;
  List<EarYearData>? data;

  EarYearModel({this.total, this.data});

  EarYearModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <EarYearData>[];
      json['data'].forEach((v) {
        data!.add(new EarYearData.fromJson(v));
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

class EarYearData {
  String? aid;
  String? loginid;
  String? name;

  EarYearData({this.aid, this.loginid, this.name});

  EarYearData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['name'] = this.name;
    return data;
  }
}
