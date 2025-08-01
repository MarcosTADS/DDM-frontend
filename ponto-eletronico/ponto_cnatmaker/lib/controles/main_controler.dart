import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MainController extends ChangeNotifier {
  bool _estaCarregando = false;
  String? _errorMessage;
  String? _authToken; // Armazena o token de autenticação
  String? _matricula;
  String? _nome;

  bool get estaCarregando => _estaCarregando;
  String? get errorMessage => _errorMessage;
  String? get authToken => _authToken;
  String? get matricula => _matricula;
  String? get nome => _nome;

  Future<void> login(String matricula, String senha) async {
    _estaCarregando = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse('http://10.0.2.2:8000/api/login/');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "matricula": matricula,
          "password": senha,
        }),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        _authToken = responseData['token']; // Salva o token retornado
        _matricula = matricula;

        final userData = responseData['user'];
        _nome = userData['first_name'];

        print('Login com sucesso! Token: $_authToken');
        print('Dados do usuário: $responseData');
        print('Nome do usuário: $_nome');
        print('Matrícula do usuário: $_matricula');
        notifyListeners();
      } else {
        _errorMessage = 'Matrícula ou senha inválidos.';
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

  Future<void> fetchBolsistas() async {
    if (_authToken == null) {
      _errorMessage = 'Usuário não autenticado.';
      notifyListeners();
      return;
    }

    final url = Uri.parse('http://127.0.0.1:8000/api/bolsistas/');
    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Token $_authToken',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        print('Dados dos bolsistas: ${response.body}');
      } else {
        print('Erro ao buscar bolsistas: ${response.statusCode}');
      }
    } catch (e) {
      print('Exceção na requisição: $e');
    }
  }
}