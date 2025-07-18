import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MainController extends ChangeNotifier {

  bool _estaCarregando = false;
  String? _errorMessage;

  bool get estaCarregando => _estaCarregando;
  String? get errorMessage => _errorMessage;

  Future<void> login(String matricula, String senha) async {
    _estaCarregando = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse('http://127.0.0.1:8000/api/login/');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Token cf6fd9f5dc8111d1f9bbc0eb2b80e7f574b85531'
        },
        body: jsonEncode({
          "matricula": matricula,
          "password": senha,
        }),
      );

      if (response.statusCode == 200) {
        print('Login com sucesso!');
      } else {
        _errorMessage = 'E-mail ou senha inválidos.';
        print('Erro de login: ${response.statusCode}');
      }
    } catch (e) {
      _errorMessage = 'Erro de conexão. Tente novamente.';
      print('Exceção na requisição: $e');
    } finally {
      _estaCarregando = false;
      notifyListeners();
    }
  }
}