import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VotingPage(),
    );
  }
}

class VotingPage extends StatefulWidget {
  const VotingPage({super.key});

  @override
  State<VotingPage> createState() => _VotingPageState();
}

class _VotingPageState extends State<VotingPage> {
  int votesA = 0;
  int votesB = 0;

  void voteA() {
    setState(() {
      votesA++;

    });
  }

  void voteB() {
    setState(() {
      votesB++;
    });
  }
  //funcao de verificacao para saber o vencedor
  String PegarResultado(){
    if (votesA > votesB){
      return "Vencedor: Sansung";
    }else if (votesB > votesA){
      return "Vencedor: Iphone";
    }else{
      return "Empate";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App de Votação'),
        centerTitle: true,
      ),
        body: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // 🔹 Linha com os dois cards
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: _buildOption(
                      title: 'Samsung',
                      votes: votesA,
                      onPressed: voteA,
                    ),
                  ),

                  const SizedBox(width: 26),

                  Expanded(
                    child: _buildOption(
                      title: 'iPhone',
                      votes: votesB,
                      onPressed: voteB,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              if (votesA > 0 || votesB > 0)
                Text( PegarResultado(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                    color: Colors.blue,
                  ) ,
                ),

            ],
          ),
        ),
    );
  }

  Widget _buildOption({
    required String title,
    required int votes,
    required VoidCallback onPressed,
  }) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Votos: $votes',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onPressed,
              child: const Text('Votar'),
            ),
          ],
        ),
      ),
    );
  }
}
