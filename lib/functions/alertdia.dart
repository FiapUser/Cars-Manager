import 'package:flut/functions/snack.dart';
import 'package:flut/vars.dart';
import 'package:flut/widgets/btntext.dart';
import 'package:flut/widgets/text.dart';
import 'package:flutter/material.dart';

void alert(BuildContext context, String text){
  showDialog(
    context: context, 
    builder: (context){
      return AlertDialog(
        title: Text("Finalizar Reserva"),
        content: Text(text),
        actions: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Tex(context, "Veículo escolhido: $resVe"),
              SizedBox(height: 20),
              Tex(context, "Quantidade de dias: $resDias"),
              SizedBox(height: 20),
              Tex(context, "Tem seguro? $resSeg"),
              SizedBox(height: 20),
              Tex(context, "Tem Gps? $resGps"),
              SizedBox(height: 20),
              Tex(context, "Tem Motorista Adicional? $resMot"),
              SizedBox(height: 20),
              Tex(context, "Valor Bruto: $resBrut"),
              SizedBox(height: 20),
              Tex(context, "Desconto: $resDescont"),
              SizedBox(height: 20),
              Tex(context, "Valor Final: $resValorFinal"),
              SizedBox(height: 20),
            ],
          ),
          btnText(context, "Cancelar", (){
            Navigator.pop(context);
          }),
          btnText(context, "Confirmar Reserva", (){
            snack(context, "Reserva realizada com sucesso!");
            Navigator.pop(context);
          }),
        ],
      );
    },
  );
}