// import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
class AppPreference {
  // Method to get a string value
  static Future<String?> getString(String key) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? getVal = sp.getString(key);
    return getVal;
  }
  // Method to set a string value
  static Future<bool> setString(String key, var value) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.setString(key, value);
  }
  // Method to get a bool value
  static Future<bool?> getBool(String key) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    bool? getVal = sp.getBool(key);
    return getVal;
  }

  // Method to set a bool value
  static Future<bool> setBool(String key,var value) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.setBool(key, value);
  }
   //clear preference for logout to clear save data
  static Future<bool?> clearPreference() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.clear();
  }
}
// class FirebaseService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   Future<void> verifyPhoneNumber({
//     required String phoneNumber,
//     required Function(String verificationId) onCodeSent,
//     required Function(PhoneAuthCredential) onVerificationCompleted,
//     required Function(FirebaseAuthException) onVerificationFailed,
//     Function(String verificationId)? onTimeout,
//     int? forceResendingToken,
//   }) async {
//     await _auth.verifyPhoneNumber(
//       phoneNumber: phoneNumber,
//       timeout: const Duration(seconds: 60),
//       verificationCompleted: onVerificationCompleted,
//       verificationFailed: onVerificationFailed,
//       codeSent: (verificationId, resendToken) => onCodeSent(verificationId),
//       codeAutoRetrievalTimeout: (verificationId) =>
//           onTimeout?.call(verificationId),
//       forceResendingToken: forceResendingToken,
//     );
//   }
//
//   Future<void> signInWithOtp(
//       {required String verificationId, required String otp}) async {
//     PhoneAuthCredential credential = PhoneAuthProvider.credential(
//       verificationId: verificationId,
//       smsCode: otp,
//     );
//     await _auth.signInWithCredential(credential);
//   }
// }
class CacheManagerLocalData {
  static final CacheManagerLocalData _instance = CacheManagerLocalData._internal();
  factory CacheManagerLocalData() => _instance;
  CacheManagerLocalData._internal();

  final Map<String, dynamic> _cache = {};
  final Map<String, DateTime> _cacheTimestamps = {};

  bool containsKey(String key) => _cache.containsKey(key) && _cacheTimestamps.containsKey(key);
  void storeData(String key, dynamic data) {
    _cache[key] = data;
    _cacheTimestamps[key] = DateTime.now();
  }
  dynamic getData(String key) {
    return _cache[key];
  }
  bool isValid(String key, int minutes) {
    if (!containsKey(key)) return false;
    return DateTime.now().difference(_cacheTimestamps[key]!).inMinutes < minutes;
  }

  dynamic removeCache(){
    _cache.clear();
    _cacheTimestamps.clear();
  }
}