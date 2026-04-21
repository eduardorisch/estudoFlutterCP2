import 'package:ex2_cp/IngressosHeader.dart';
import 'package:ex2_cp/ingressos_enum.dart';
import 'package:ex2_cp/jogos_enum.dart';
import 'package:flutter/material.dart';

class ResumoScreen extends StatefulWidget {
  String nome;
  Jogos selectedJogo;
  Ingressos selectedIngresso;
  bool estacionamento;
  bool lanche;
  bool vip;
  bool torcendoCasa;
  int quantidade;
  final VoidCallback onVoltar;

  ResumoScreen({
    super.key,
    required this.nome,
    required this.selectedJogo,
    required this.selectedIngresso,
    required this.estacionamento,
    required this.lanche,
    required this.vip,
    required this.torcendoCasa,
    required this.quantidade,
    required this.onVoltar,
  });

  @override
  State<ResumoScreen> createState() => _ResumoScreenState();
}

class _ResumoScreenState extends State<ResumoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Ingressosheader(),
            SizedBox(height: 20),
            Text(
              "Resumo da compra: ",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Center(
              child: switch (widget.selectedJogo) {
                Jogos.pvc => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "images/palmeiras.png",
                      width: 160,
                      height: 160,
                    ),
                    Text(
                      "VS",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset(
                      "images/coritians.png",
                      width: 160,
                      height: 160,
                    ),
                  ],
                ),
                Jogos.vvf => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset("images/vasco.png", width: 160, height: 160),
                    Text(
                      "VS",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset("images/flamengo.png", width: 160, height: 160),
                  ],
                ),
              },
            ),
            SizedBox(height: 20),
            Text("Nome: ${widget.nome}"),
            Text("Jogo: ${widget.selectedJogo.title}"),
            Text("Ingresso: ${widget.selectedIngresso.title}"),
            Text("Quantidade: ${widget.quantidade}"),
            switch (widget.torcendoCasa) {
              true => Text("Torcida: Casa"),
              false => Text("Torcida: Rival"),
            },
            Text(
              "Serviços: ${buildServicos(widget.estacionamento, widget.lanche, widget.vip)}",
            ),
            Text(
              "Total: R\$ ${buildTotal(widget.selectedIngresso, widget.estacionamento, widget.lanche, widget.vip, widget.quantidade)}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.onVoltar,
                child: Text("Voltar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String buildServicos(bool est, bool lan, bool vip) {
  List<String> servicos = [];

  if (est) {
    servicos.add("Estacionamento");
  }
  if (lan) {
    servicos.add("Lanche");
  }
  if (vip) {
    servicos.add("VIP");
  }

  if (servicos.isEmpty) {
    return "Nenhum";
  }

  if (servicos.length == 1) {
    return servicos[0];
  }

  String aux = servicos.removeLast();
  return "${servicos.join(", ")} e $aux";
}

double buildTotal(Ingressos ing, bool est, bool lan, bool vip, int qt) {
  double total = 0;

  total += ing.price;

  if (est) {
    total += 50.00;
  }
  if (lan) {
    total += 20.00;
  }
  if (vip) {
    total += 90.00;
  }

  total *= qt;

  return total;
}
