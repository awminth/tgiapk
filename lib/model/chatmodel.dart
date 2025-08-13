import 'dart:convert';

ChatModel chatDataFromJson(String str) => ChatModel.fromJson(json.decode(str));

String chatDataToJson(ChatModel data) => json.encode(data.toJson());

class ChatModel {
  int? total;
  List<ChatData>? data;

  ChatModel({this.total, this.data});

  ChatModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <ChatData>[];
      json['data'].forEach((v) {
        data!.add(new ChatData.fromJson(v));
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

class ChatData {
  String? aid;
  String? loginid;
  String? fromuser;
  String? touser;
  String? message;
  String? date;
  String? view;
  String? messagetype;

  ChatData(
      {this.aid,
      this.loginid,
      this.fromuser,
      this.touser,
      this.message,
      this.date,
      this.view,
      this.messagetype});

  ChatData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    fromuser = json['fromuser'];
    touser = json['touser'];
    message = json['message'];
    date = json['date'];
    view = json['view'];
    messagetype = json['messagetype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['fromuser'] = this.fromuser;
    data['touser'] = this.touser;
    data['message'] = this.message;
    data['date'] = this.date;
    data['view'] = this.view;
    data['messagetype'] = this.messagetype;
    return data;
  }
}
