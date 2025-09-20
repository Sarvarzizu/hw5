import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthRepository {
  Future<bool> register(String name, String phone) async {
    var response = await http.post(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/auth/register/'),
      body: {'name': name, 'phone': phone, 'method': 'WHATSAPP'},
    );
    if (response.statusCode == 200) {
      return true;
    }
    return false;
  }
}
