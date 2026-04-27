import 'package:flutter/material.dart';

double calcularIMC(double peso, double altura) {
  if (altura > 3) {
    altura = altura / 100;
  }

  return peso / (altura * altura);
}

class IMCResultado {
  final String classificacao;
  final Color cor;

  IMCResultado({
    required this.classificacao,
    required this.cor,
  });
}

IMCResultado obterResultadoIMC(double imc) {
  if (imc < 18.5) {
    return IMCResultado(
      classificacao: "Abaixo do peso",
      cor: Colors.blue,
    );
  } else if (imc < 25) {
    return IMCResultado(
      classificacao: "Peso normal",
      cor: Colors.green,
    );
  } else if (imc < 30) {
    return IMCResultado(
      classificacao: "Excesso de peso",
      cor: Colors.orange,
    );
  } else {
    return IMCResultado(
      classificacao: "Obesidade",
      cor: Colors.red,
    );
  }
}