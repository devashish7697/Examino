import 'package:examino/data/model/auth/login_response.dart';
import 'package:examino/data/model/user/user_model.dart';
import 'package:examino/data/service/auth/auth_service.dart';
import 'package:examino/data/storage/storage_helper.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AuthRepository {

  final AuthService service;
  final StorageHelper storageHelper;
  AuthRepository(this.service, this.storageHelper){
    print('________AUTH REPO CREATEDE__________');
  }

  //login method
  Future<UserModel> login({required String usernameOrEmail, required String password}) async {

    final response = await service.login(usernameOrEmail: usernameOrEmail, password: password);

    // 2. handle error
    if (!response.success || response.data == null) {
      throw Exception(response.message ?? "Login failed");
    }

    final json = response.data!;

    // mapping json to Our Login Response ( Auth + token )
    final loginRes = LoginResponse.fromJson(json);
    final user = loginRes.user;
    final token = loginRes.token;
    print("token in auth repo : ${token}");

    // store token and user in secure storage for future auto login
    await storageHelper.writeToken(token);

    print("Writing User : ${user}");
    await storageHelper.writeUser(user);

    // returning user model to controller as if needs user data
    return user;
  }

  // signup method
  Future<UserModel> signUp({
    required String username,
    required String password,
    required String name,
    required String email,
  }) async {

    try {
      final response = await service.signup({
        'email' : email,
        "username": username,
        "password": password,
        "name": name
      });

      // 2. handle error
      if (!response.success || response.data == null) {
        throw Exception(response.message ?? "registeration failed");
      }

      print('signup response success in Repo');
      //getting json data from response
      final json = response.data!;

      // mapping json to Our Login Response ( Auth + token )
      final user = UserModel.fromJson(json);

      return user;
    } catch (e) {
      print("catch fn occur in repo");
      print(e.toString());
      return throw Exception("registeration failed");
    }

  }

  // get user method
  Future<UserModel> getUser({
    required int id,
  }) async {
    
    final response = await service.getUser(id);

    // 2. handle error
    if (!response.success || response.data == null) {
      throw Exception(response.message ?? "Error in fetching user");
    }

    //getting json data from response
    final json = response.data!;

    // mapping json to Our Login Response ( Auth + token )
    final user = UserModel.fromJson(json);

    return user;
  }

  // Auto login -----------
  Future<UserModel?> autoLogin() async {

    final token = await storageHelper.readToken();
    print("Reading Token from storage : ${token}");
    if(token == null || token.isEmpty){
      return null;
    }

    // know token is expiry or not
    try {
      bool isExpired = JwtDecoder.isExpired(token);
      if(isExpired){
        print("deleting all storage if expired");
        await storageHelper.deleteAll();
        return null;
      }
    } catch (_) {
      print("deleting all storage if expired");
      await storageHelper.deleteAll();
      return null;
    }

    final user = await storageHelper.readUser();
    print('User getting from storage : ${user.toString()}');
    if (user == null){
      await storageHelper.deleteAll();
      return null;
    }
    return user;
  }

  // Logout -----------------
  Future<void> logout() async {
    await storageHelper.deleteAll();
  }

}