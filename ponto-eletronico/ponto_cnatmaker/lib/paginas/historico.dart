import 'package:flutter/material.dart';
import 'package:ponto_cnatmaker/data/data_base.dart';
import 'package:provider/provider.dart';

class HistoricoScreen extends StatelessWidget {
  final String matriculaUsuario;

  const HistoricoScreen({super.key, required this.matriculaUsuario});

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<AppDatabase>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Histórico de Pontos'),
        backgroundColor: const Color(0xFF2FBC7C),
      ),
      body: FutureBuilder<List<Registro>>(

        future: db.getRegistrosDoUsuario(matriculaUsuario),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar o histórico: ${snapshot.error}'));
          }

          final registros = snapshot.data;
          if (registros == null || registros.isEmpty) {
            return const Center(child: Text('Nenhum ponto registrado ainda.'));
          }

          return ListView.builder(
            itemCount: registros.length,
            itemBuilder: (context, index) {
              final registro = registros[index];
              final dataFormatada = "${registro.dataHora.day}/${registro.dataHora.month}/${registro.dataHora.year}";
              final horaFormatada = "${registro.dataHora.hour}:${registro.dataHora.minute.toString().padLeft(2, '0')}";

              return ListTile(
                leading: Icon(
                  registro.tipo == 'Entrada' ? Icons.login : Icons.logout,
                  color: registro.tipo == 'Entrada' ? Colors.green : Colors.red,
                ),
                title: Text(
                  '${registro.tipo} - $dataFormatada',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('ID do Registro: ${registro.id}'),
                trailing: Text(
                  horaFormatada,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            },
          );
        },
      ),
    );
  }
}