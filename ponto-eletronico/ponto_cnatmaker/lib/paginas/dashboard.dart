import 'package:flutter/material.dart';
import 'package:ponto_cnatmaker/data/data_base.dart';
import 'package:ponto_cnatmaker/paginas/sucesso_ponto.dart';
import 'package:provider/provider.dart';
import 'package:drift/drift.dart' as drift;
import 'package:ponto_cnatmaker/paginas/login.dart';
import 'package:ponto_cnatmaker/paginas/historico.dart';
import 'package:ponto_cnatmaker/controles/main_controler.dart';


class DashboardScreen extends StatelessWidget {
  final String nomeUsuario;
  final String matriculaUsuario;

  const DashboardScreen({
    super.key,
    required this.nomeUsuario,
    required this.matriculaUsuario,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFF0F8FF);
    const Color accentColor = Color(0xFF88D084);
    const Color textColor = Color(0xFF333333);

    final db = Provider.of<AppDatabase>(context, listen: false);
    final mainController = Provider.of<MainController>(context);

    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: SizedBox(
          height: 40,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: textColor),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()));
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // --- IMAGEM DE PERFIL ---
              const CircleAvatar(
                radius: 62,
                backgroundColor: Color(0xFF333333),
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  backgroundImage:
                  AssetImage('assets/perfil_image.png'),
                ),
              ),
              const SizedBox(height: 16),

              // --- NOME DO USUÁRIO ---
              Text(
                "${mainController.nome}",
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Bem-vindo(a) de volta!',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),

              //Registrar ponto
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2FBC7C),
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onPressed: () async {
                  final agora = DateTime.now();
                  final novoRegistro = RegistrosCompanion(
                    matriculaUsuario: drift.Value(matriculaUsuario),
                    dataHora: drift.Value(agora),
                    tipo: drift.Value("Entrada"),
                  );
                  await db.adicionarRegistro(novoRegistro);

                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ponto registrado com sucesso!'),
                        backgroundColor: Colors.green,
                      ));
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ConfirmationScreen(
                        nomeUsuario: "${mainController.nome}",
                        matriculaUsuario: matriculaUsuario,
                        pontoDateTime: agora,
                        tipoPonto: "Entrada",
                      ),
                    ),
                  );
                },
                icon:
                const Icon(Icons.touch_app, color: Colors.black, size: 28),
                label: const Text(
                  'Registrar Ponto',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              _buildSecondaryButton(
                context: context,
                icon: Icons.history,
                label: 'Ver Histórico',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HistoricoScreen(
                        matriculaUsuario: matriculaUsuario,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _buildSecondaryButton(
                context: context,
                icon: Icons.bar_chart,
                label: 'Ver Estatísticas',
                onPressed: () {
                  print("Botão 'Ver Estatísticas' pressionado");
                },
              ),

              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black,
        minimumSize: const Size(double.infinity, 50),
        side: const BorderSide(color: Color(0xFF2FBC7C), width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.black),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
