import 'package:flutter/material.dart';

// --- INSTRUÇÕES DE EXECUÇÃO ---
// Este arquivo é um 'main.dart' completo e pode ser executado para visualizar a tela de cadastro.
// Para que a TELA e o LOGO funcionem, siga os mesmos passos da tela de login:
//
// 1. Certifique-se que a pasta 'assets' existe na raiz do seu projeto.
// 2. Certifique-se que o seu logo ('logo.png') está dentro da pasta 'assets'.
// 3. Verifique se o seu arquivo `pubspec.yaml` contém a referência à pasta de assets:
//
// flutter:
//   uses-material-design: true
//   assets:
//     - assets/
//
// 4. Execute este arquivo 'main.dart'.

void main() {
  runApp(const Cadastro());
}

// O widget MyApp é o ponto de entrada do seu aplicativo.
class Cadastro extends StatelessWidget {
  const Cadastro({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CNAT Maker Cadastro',
      // Remove o banner de "Debug" no canto superior direito
      debugShowCheckedModeBanner: false,
      // Define a SignUpScreen como a tela inicial do app para teste
      home: SignUpScreen(),
    );
  }
}


// --- WIDGET DA TELA DE CADASTRO ---
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Controladores para os campos de senha, para gerenciar a visibilidade
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    // Reutiliza as mesmas cores da tela de login para consistência
    const Color primaryColor = Color(0xFF1B7A73); // Verde escuro do fundo
    const Color accentColor = Color(0xFF88D084); // Verde claro do botão
    const Color textFieldBgColor = Color(0xFFE6E6E6); // Cinza claro dos campos de texto
    const Color textColor = Colors.white;

    // Obtém o tamanho da tela para um layout responsivo
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: screenHeight - MediaQuery.of(context).padding.top),
            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const Spacer(flex: 2),

                    // --- LOGO ---
                    SizedBox(
                      height: screenHeight * 0.1,
                      child: Image.asset(
                        'assets/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- TÍTULO CADASTRO ---
                    const Text(
                      'Cadastro',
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
                      'Acesse o Sistema Maker:',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // --- CAMPOS DE TEXTO ---
                    _buildTextField(label: 'Nome completo:'),
                    const SizedBox(height: 15),
                    _buildTextField(label: 'Email:', keyboardType: TextInputType.emailAddress),
                    const SizedBox(height: 15),
                    _buildTextField(label: 'CPF:', keyboardType: TextInputType.number),
                    const SizedBox(height: 15),
                    _buildTextField(label: 'Telefone:', keyboardType: TextInputType.phone),
                    const SizedBox(height: 15),
                    _buildPasswordField(
                      label: 'Senha:',
                      isObscured: _isPasswordObscured,
                      onToggleVisibility: () {
                        setState(() {
                          _isPasswordObscured = !_isPasswordObscured;
                        });
                      },
                    ),
                    const SizedBox(height: 15),
                    _buildPasswordField(
                      label: 'Confirmar senha:',
                      isObscured: _isConfirmPasswordObscured,
                      onToggleVisibility: () {
                        setState(() {
                          _isConfirmPasswordObscured = !_isConfirmPasswordObscured;
                        });
                      },
                    ),
                    const SizedBox(height: 30),

                    // --- BOTÃO CADASTRAR ---
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      onPressed: () {
                        // TODO: Implementar a lógica de cadastro aqui
                        print('Botão Cadastrar pressionado!');
                      },
                      child: const Text(
                        'Cadastrar',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // --- DIVISOR E LINK DE LOGIN ---
                    const Divider(color: Colors.white54),
                    const SizedBox(height: 5),
                    InkWell(
                      onTap: () {
                        // TODO: Implementar navegação para a tela de login
                        print('Link "Acessar" pressionado');
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Já possui uma conta? ',
                            style: TextStyle(color: textColor, fontSize: 14),
                          ),
                          Text(
                            'Acessar',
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
                    const Spacer(flex: 3),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para criar campos de texto padrão
  Widget _buildTextField({required String label, TextInputType? keyboardType}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextFormField(
          keyboardType: keyboardType,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFE6E6E6),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
          ),
        ),
      ],
    );
  }

  // Widget auxiliar para criar campos de senha
  Widget _buildPasswordField({
    required String label,
    required bool isObscured,
    required VoidCallback onToggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextFormField(
          obscureText: isObscured,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFE6E6E6),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
            suffixIcon: IconButton(
              icon: Icon(
                isObscured ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey[600],
              ),
              onPressed: onToggleVisibility,
            ),
          ),
        ),
      ],
    );
  }
}