import 'package:flutter/material.dart';
import 'dart:async';

class ConfirmationScreen extends StatelessWidget {
  final String nomeUsuario;
  final String matriculaUsuario;
  final DateTime pontoDateTime;
  final String tipoPonto;

  const ConfirmationScreen({
    super.key,
    required this.nomeUsuario,
    required this.matriculaUsuario,
    required this.pontoDateTime,
    required this.tipoPonto,
  });


  @override
  Widget build(BuildContext context) {
    const Color backgroundColor = Color(0xFFF0F8FF); // Fundo claro
    const Color primaryAccentColor = Color(0xFF2FBC7C); // Verde principal
    const Color darkTextColor = Color(0xFF333333); // Texto escuro
    const Color cardBackgroundColor = Colors.white; // Fundo do card

    final String formattedDate = "${pontoDateTime.day.toString().padLeft(2, '0')}/${pontoDateTime.month.toString().padLeft(2, '0')}/${pontoDateTime.year}";
    final String formattedTime = "${pontoDateTime.hour.toString().padLeft(2, '0')}:${pontoDateTime.minute.toString().padLeft(2, '0')}";

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: darkTextColor),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: SizedBox(
          height: 40,
          child: Image.asset(
            'assets/CNAT_Maker.png',
            fit: BoxFit.contain,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: darkTextColor),
            onPressed: () {
              // Lógica de logout
            },
          )
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- CARD DE COMPROVANTE ---
              Container(
                decoration: BoxDecoration(
                    color: cardBackgroundColor,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.15),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      //Inicio cabeçalho
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const CircleAvatar(
                            radius: 35,
                            backgroundColor: backgroundColor,
                            backgroundImage: AssetImage('assets/perfil_image.png'),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  nomeUsuario,
                                  style: const TextStyle(
                                    color: darkTextColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Matrícula: $matriculaUsuario",
                                  style: TextStyle(
                                    color: darkTextColor.withOpacity(0.7),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Divider(color: Colors.black12),
                      const SizedBox(height: 10),

                      _buildInfoRow(
                        icon: Icons.check_circle,
                        label: 'Status',
                        value: 'Ponto Registrado!',
                        valueColor: primaryAccentColor,
                      ),
                      _buildInfoRow(
                        icon: Icons.push_pin,
                        label: 'Tipo',
                        value: tipoPonto,
                      ),
                      _buildInfoRow(
                        icon: Icons.calendar_today,
                        label: 'Data',
                        value: formattedDate,
                      ),
                      _buildInfoRow(
                        icon: Icons.access_time_filled,
                        label: 'Hora',
                        value: formattedTime,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: darkTextColor,
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(color: primaryAccentColor, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Voltar para o Início',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color valueColor = const Color(0xFF333333),
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2FBC7C), size: 20),
          const SizedBox(width: 12),
          Text(
            '$label:',
            style: TextStyle(
              color: const Color(0xFF333333).withOpacity(0.7),
              fontSize: 15,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
