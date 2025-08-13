class Config {
  // static String path = "http://192.168.70.215:80/privateschooltgi/api/";
  static String path = "https://tgieducationgroup.com/api/";

  static String pid = "";
  static String psw = "";
  static String name = "";
  static double amount = 0;
  static String email = "";
  static String loginid = "";
  static String image = "";
  static String share = "https://kyoungunity.com/apk_file/lottery.apk";
  static String msg = "";
  static String count = "0";
  static String studentid = "";
  static String parentid = "";

  static String vno = "", qrcode = "", qrrdt = "";
  static RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
  static Function(Match) mathFunc = (Match match) => '${match[1]},';
}
