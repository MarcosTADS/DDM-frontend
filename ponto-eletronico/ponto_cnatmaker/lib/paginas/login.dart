import 'package:flutter/material.dart';
import 'package:ponto_cnatmaker/paginas/cadastro.dart';
import 'package:ponto_cnatmaker/paginas/dashboard.dart';
import 'package:ponto_cnatmaker/controles/main_controler.dart';
import 'package:provider/provider.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordObscured = true;
  final _matriculaController = TextEditingController();
  final _senhaController = TextEditingController();

  @override
  void dispose() {
    _matriculaController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFF0F8FF); // fundo
    const Color accentColor = Color(0xFF2FBC7C); // botão
    const Color textFieldBgColor = Color(0xFFE6E6E6); // campos de texto
    const Color textColor = Color(0xFF333333);

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Consumer<MainController> (
        builder: (context, controller, child) {
          return Scaffold(
            backgroundColor: primaryColor,
            body: SafeArea(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: screenHeight - MediaQuery.of(context).padding.top),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1), // 10% da largura da tela como padding
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          const Spacer(),

                          // --- LOGO ---
                          SizedBox(
                            height: screenHeight * 0.1,
                            child: Image.asset(
                              'assets/CNAT_Maker.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 40),

                          // --- TÍTULO LOGIN ---
                          const Text(
                            'Login',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // --- SUBTÍTULO ---
                          const Text(
                            'Acesse ao Sistema Maker:',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 30),

                          // --- CAMPO MATRÍCULA ---
                          const Text(
                            'Matrícula:',
                            style: TextStyle(color: textColor, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            keyboardType: TextInputType.number,
                            controller: _matriculaController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: textFieldBgColor,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: textColor,
                                  width: 1.0,
                                )
                              ),
                              contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // --- CAMPO SENHA ---
                          const Text(
                            'Senha:',
                            style: TextStyle(color: textColor, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _senhaController,
                            obscureText: _isPasswordObscured,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: textFieldBgColor,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: textColor,
                                  width: 1.0,
                                )
                              ),
                              contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isPasswordObscured ? Icons.visibility_off : Icons.visibility,
                                  color: Colors.grey[600],
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordObscured = !_isPasswordObscured;
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),

                          if (controller.errorMessage != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Text(
                                controller.errorMessage!,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),

                          // --- BOTÃO ACESSAR ---
                          controller.estaCarregando ?
                          const CircularProgressIndicator() :
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor,
                              padding: const EdgeInsets.symmetric(vertical: 16.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            onPressed: () async {
                              final matricula = _matriculaController.text;
                              final senha = _senhaController.text;

                              if (matricula.isEmpty || senha.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Preencha todos os campos')),
                              );
                                return;
                              }

                              await controller.login(matricula, senha);

                              if (controller.errorMessage != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(controller.errorMessage!)),
                                );
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) =>
                                      DashboardScreen(
                                        nomeUsuario: matricula,
                                        matriculaUsuario: matricula,)),
                                );
                              };
                            },
                            child: const Text(
                              'Acessar',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // --- LINK ESQUECEU A SENHA ---
                          TextButton(
                            onPressed: () {
                            },
                            child: const Text(
                              'Esqueceu ou deseja alterar sua senha?',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 14,
                                decoration: TextDecoration.underline,
                                decorationColor: textColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // --- DIVISOR ---
                          const Divider(color: textColor),
                          const SizedBox(height: 10),

                          // --- LINK CRIAR CONTA ---
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const CadastroScreen() )
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text(
                                  'Não possui uma conta? ',
                                  style: TextStyle(color: textColor, fontSize: 14),
                                ),
                                Text(
                                  'Criar',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    decorationColor: textColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),

                          // --- DIVISOR ---
                          const Divider(color: textColor),
                          const SizedBox(height: 20),

                          // --- LINK LOGIN EMPRESA ---
                          TextButton(
                            onPressed: () {
                              print('Link "Login Empresa" pressionado');
                            },
                            child: const Text(
                              'Você desejar entrar como uma\nempresa do ITNC/CNAT?',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: textColor,
                                fontSize: 14,
                                decoration: TextDecoration.underline,
                                decorationColor: textColor,
                              ),
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }
    );
  }
}