import 'package:dio/dio.dart';
import 'package:e_commerce/Auth/Authmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authservice {
  static Future<Authmodel> SignUpService({
    required String name,
    required String phone,
    required String password,
    required String email,
  }) async {
    Dio dio = Dio();
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        'name': name,
        'phone': phone,
        'password': password,
        'email': email,
      },
    );
    return Authmodel.fromJson(response.data);
  }

  static Future<Authmodel> LoginService({
    required String password,
    required String email,
  }) async {
    Dio dio = Dio();
    SharedPreferences prefs = await SharedPreferences.getInstance();

    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login",
      data: {'password': password, 'email': email},
    );
    await prefs.setString("token", response.data["data"]['token']);
    print(prefs.getString("token"));
    return Authmodel.fromJson(response.data);
  }
}
