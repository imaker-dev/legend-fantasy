import 'package:flutter_dotenv/flutter_dotenv.dart';

class UrlKeys{
  static String mainUrl = dotenv.env['MAIN_URL'].toString();
  static String paymentKey = dotenv.env['PAYMENT_KEY'].toString();
  static String paymentKeyTest = dotenv.env['PAYMENT_KEY_TEST'].toString();
}
