import 'package:flutter/material.dart';
import 'package:ponto_cnatmaker/paginas/cadastro.dart';


void main() {
  runApp(const Login());
}

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CNAT Maker Login',
      // Remove o banner de "Debug" no canto superior direito
      debugShowCheckedModeBanner: false,
      // Define a LoginScreen como a tela inicial do app
      home: LoginScreen(),
    );
  }
}


// --- WIDGET DA TELA DE LOGIN ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controlador para o campo de senha, para gerenciar a visibilidade
  bool _isPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    // Define as cores exatas da paleta da imagem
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
          // Garante que a tela seja rolável em dispositivos menores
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
                      height: screenHeight * 0.1, // 10% da altura da tela
                      child: Image.asset(
                        'assets/logo.png', // Certifique-se que o caminho está correto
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

                    // --- CAMPO EMAIL ---
                    const Text(
                      'Email:',
                      style: TextStyle(color: textColor, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: textFieldBgColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: BorderSide.none, // Sem borda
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
                      obscureText: _isPasswordObscured,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: textFieldBgColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordObscured ? Icons.visibility_off : Icons.visibility,
                            color: Colors.grey[600],
                          ),
                          onPressed: () {
                            // Atualiza o estado para mostrar/ocultar a senha
                            setState(() {
                              _isPasswordObscured = !_isPasswordObscured;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- BOTÃO ACESSAR ---
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      onPressed: () {
                        // TODO: Implementar a lógica de login aqui
                        print('Botão Acessar pressionado!');
                      },
                      child: const Text(
                        'Acessar',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black, // Cor do texto do botão
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- LINK ESQUECEU A SENHA ---
                    TextButton(
                      onPressed: () {
                        // TODO: Implementar navegação para tela de recuperação de senha
                        print('Link "Esqueceu a senha" pressionado');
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
                    const Divider(color: Colors.white54),
                    const SizedBox(height: 10),

                    // --- LINK CRIAR CONTA ---
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const Cadastro() )
                        );
                        print('Link "Criar" pressionado');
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
                    const Divider(color: Colors.white54),
                    const SizedBox(height: 20),

                    // --- LINK LOGIN EMPRESA ---
                    TextButton(
                      onPressed: () {
                        // TODO: Implementar lógica para login de empresa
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
}