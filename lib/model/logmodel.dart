import 'dart:convert';

LogModel logDataFromJson(String str) => LogModel.fromJson(json.decode(str));

String logDataToJson(LogModel data) => json.encode(data.toJson());

class LogModel {
  int? total;
  List<LogData>? data;

  LogModel({this.total, this.data});

  LogModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <LogData>[];
      json['data'].forEach((v) {
        data!.add(new LogData.fromJson(v));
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

class LogData {
  String? aid;
  String? description;
  String? date;
  String? username;

  LogData({this.aid, this.description, this.date, this.username});

  LogData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    description = json['description'];
    date = json['date'];
    username = json['username'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['description'] = this.description;
    data['date'] = this.date;
    data['username'] = this.username;
    return data;
  }
}
