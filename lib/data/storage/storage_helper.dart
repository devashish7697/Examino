import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/utils/storage_keys.dart';
import '../model/user/user_model.dart';

class StorageHelper {
  final FlutterSecureStorage _storage;
  StorageHelper({
    FlutterSecureStorage? storage,
  }) : _storage = storage ?? const FlutterSecureStorage();

  // ---------------------TOKEN-------------------------------------------

  // write token in secure storage
  Future<void> writeToken(String token) async {
    print("inside Secure Storage");
    print("Writing Token : ${token}");
    await _storage.write(key: StorageKeys.accessToken, value: token);
  }

  // read token from secure storage
  Future<String?> readToken() async {
    final val = await _storage.read(key: StorageKeys.accessToken);
    print("READ TOKEN = $val");
    return val;
  }

  //delete token from secure storage
  Future<void> deleteToken() => _storage.delete(key: StorageKeys.accessToken);

  // ---------------USER -----------------------------------

  // save user info
  Future<void> writeUser(UserModel user) => _storage.write(key: StorageKeys.user, value: jsonEncode(user.toJson()));

  // read user from storage
  Future<UserModel?> readUser() async {
    final s = await _storage.read(key: StorageKeys.user);
    if (s == null) return null;
    return UserModel.fromJson(jsonDecode(s) as Map<String, dynamic>);
  }

  // delete user info
  Future<void> deleteUser() => _storage.delete(key: StorageKeys.user);

  // --------------- Profile photo ------------------

  // store image path or url
  Future<void> writeDp(String path) => _storage.write(key: StorageKeys.dpKey, value: path);
  // read image from secure storage
  Future<String?> readDp() async {
    return _storage.read(key: StorageKeys.dpKey);
  }
  // delete dp
  Future<void> deleteDp() => _storage.delete(key: StorageKeys.dpKey);

  // fully clear storage
  Future<void> deleteAll() => _storage.deleteAll();
}
