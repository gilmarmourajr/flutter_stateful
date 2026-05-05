 
import 'package:flutter/material.dart';
 
void main() => runApp(VotacaoApp());
 
class VotacaoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: VotacaoPage());
  }
}
 
class VotacaoPage extends StatefulWidget {
  @override
  State<VotacaoPage> createState() => _VotacaoPageState();
}

class _VotacaoPageState extends State<VotacaoPage> {
  int contGatos = 0, contCachorros = 0;

  String verificarResultado(int gatos, int cachorros) {
    if(gatos > cachorros) return "Os gatinhos estão vencendo!";
    else if(cachorros > gatos) return "A vitória é dos cachorros!";
    else if((cachorros == gatos) && (cachorros != 0)) return "A votação está empatada!";

    return "Aguardando votos...";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simulador de Votação")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '🐱 Gatos: $contGatos   🐶 Cachorros: $contCachorros',
              style: TextStyle(fontSize: 22),
            ),
            SizedBox(height: 16),
            Text(
              verificarResultado(contGatos, contCachorros),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {
                  setState(() {
                   contGatos++;
                  });
                }, child: Text("Votar em Gatos")),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      contCachorros++;  
                    });
                  },
                  child: Text("Votar em Cachorros"),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  contGatos = 0;
                  contCachorros = 0;
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: Text("Resetar"),
            ),
          ],
        ),
      ),
    );
  }
}
 