import 'package:ex2_cp/IngressosHeader.dart';
import 'package:ex2_cp/ingressos_enum.dart';
import 'package:ex2_cp/jogos_enum.dart';
import 'package:ex2_cp/resumo_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(IngressosApp());
}

class IngressosApp extends StatelessWidget {
  const IngressosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IngressosScreen(),
    );
  }
}

class IngressosScreen extends StatefulWidget {
  const IngressosScreen({super.key});

  @override
  State<IngressosScreen> createState() => _IngressosScreenState();
}

class _IngressosScreenState extends State<IngressosScreen> {
  final TextEditingController _nomeController = TextEditingController();
  Jogos selectedJogo = Jogos.pvc;
  Ingressos selectedIngresso = Ingressos.arquibancada;
  bool estacionamento = false;
  bool lanche = false;
  bool vip = false;
  bool torcendoCasa = true;
  int quantidade = 1;
  String nome = "";
  bool resumo = false;

  @override
  void initState() {
    super.initState();

    _nomeController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (resumo) {
      return ResumoScreen(
        nome: nome,
        selectedJogo: selectedJogo,
        selectedIngresso: selectedIngresso,
        estacionamento: estacionamento,
        lanche: lanche,
        vip: vip,
        torcendoCasa: torcendoCasa,
        quantidade: quantidade,
        onVoltar: () {
          setState(() {
            resumo = false;
          });
        },
      );
    }

    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Ingressosheader(),
            SizedBox(height: 20),
            DropdownButtonFormField<Jogos>(
              value: selectedJogo,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Jogos',
                border: UnderlineInputBorder(),
              ),
              items: Jogos.values.map((jogo) {
                return DropdownMenuItem(value: jogo, child: Text(jogo.title));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedJogo = value!;
                });
              },
            ),
            SizedBox(height: 20),
            TextField(
              controller: _nomeController,
              decoration: InputDecoration(
                labelText: 'Nome do Tordecedor',
                border: UnderlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Tipos de Ingresos"),
            ),
            Column(
              children: [
                RadioListTile<Ingressos>(
                  value: Ingressos.arquibancada,
                  groupValue: selectedIngresso,
                  title: const Text('Arquibancada'),
                  onChanged: (value) {
                    setState(() {
                      selectedIngresso = value!;
                    });
                  },
                ),
                RadioListTile<Ingressos>(
                  value: Ingressos.cadeira,
                  groupValue: selectedIngresso,
                  title: const Text('Cadeira'),
                  onChanged: (value) {
                    setState(() {
                      selectedIngresso = value!;
                    });
                  },
                ),
                RadioListTile<Ingressos>(
                  value: Ingressos.camarote,
                  groupValue: selectedIngresso,
                  title: const Text('Camarote'),
                  onChanged: (value) {
                    setState(() {
                      selectedIngresso = value!;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            Align(alignment: Alignment.centerLeft, child: Text("Extras")),
            Column(
              children: [
                CheckboxListTile(
                  value: estacionamento,
                  onChanged: (value) {
                    setState(() {
                      estacionamento = value ?? false;
                    });
                  },
                  title: Text('Estacionamento'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  value: lanche,
                  onChanged: (value) {
                    setState(() {
                      lanche = value ?? false;
                    });
                  },
                  title: Text('Lanche'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  value: vip,
                  onChanged: (value) {
                    setState(() {
                      vip = value ?? false;
                    });
                  },
                  title: Text('VIP'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: Text('Torcendo para a casa?')),
                Switch(
                  value: torcendoCasa,
                  onChanged: (value) {
                    setState(() {
                      torcendoCasa = value;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Quantidade: $quantidade"),
            ),
            Slider(
              value: quantidade.toDouble(),
              min: 1,
              max: 10,
              onChanged: (value) {
                setState(() {
                  quantidade = value.toInt();
                });
              },
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  nome = _nomeController.text;
                  setState(() {
                    resumo = true;
                  });
                },
                child: Text("Comprar ingressos"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
