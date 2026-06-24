import 'package:flut/account.dart';
import 'package:flut/functions/alertdia.dart';
import 'package:flut/functions/catego.dart';
import 'package:flut/functions/fidelid.dart';
import 'package:flut/functions/locacao.dart';
import 'package:flut/functions/saida.dart';
import 'package:flut/functions/setget.dart';
import 'package:flut/functions/snack.dart';
import 'package:flut/vars.dart';
import 'package:flut/widgets/btnelev.dart';
import 'package:flut/widgets/btnicon.dart';
import 'package:flut/widgets/text.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Window(),
      routes: {
        "main": (context) => const MainApp(),
        "account": (context) => const account()
      },
    );
  }
}

class Window extends StatefulWidget {
  const Window({super.key});

  @override
  State<Window> createState() => _WindowState();
}

class _WindowState extends State<Window> {

  void call(){
    if (segGET() == "" || out_QuantDias() == 0) {
      snack(context, "Impossível de continuar");
    }else{
      setState(() {
        vistex = true;
        resDias = out_QuantDias();
        resSeg = out_Seguro();
        resGps = out_Gps();
        resMot = out_Motorista();
        resBrut = calc();
        resDescont = desconto();
        resValorFinal = out_ValorFinal();
        catColor();
        resClient = catText();
        if(segGET() == "CE"){
        resVe = "Carro econômico!";
        }else if(segGET() == "SUV"){
          resVe = "Carro SUV!";
        }else if(segGET() == "CL"){
          resVe = "Carro de Luxo!";
        }
      });
      alert(context,"Gostaria de continuar com todas essas configurações de reserva?");
    }
    
  }

  void Altop(String res){
    setState(() {
      segSET(res);
      
      print(segGET());
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue[700],
          title: Text(
            "Cars Manager",
            style: TextStyle(
              color: Colors.cyan[300],
            ),
          ),
          centerTitle: true,          
        ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
            child: Container(
             alignment: Alignment.center,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Tex(context,"Escolha o veiculo"),
                  Segmented(),
                  SizedBox(height: 20),
                  Tex(context,"Seguro Completo"),
                  CheckSeg(),
                  SizedBox(height: 20),
                  Tex(context,"GPS"),
                  CheckGps(),
                  SizedBox(height: 20),
                  Tex(context,"Motorista Adicional"),
                  Swi(),
                  SizedBox(height: 20),
                  Tex(context,"Quantidade de Dias"),
                  Sli(),
                  Tex(context, "Dias: $q"),
                  SizedBox(height: 20),
                  Visibility(
                    visible: vistex,
                    child: Column(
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
                  ),
                  btnElev(context, "Reservar", call),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.blue[700],
          child: Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: Row(
              children: [
                Spacer(flex: 2),
                btnIcon(context, (){
                  setState(() {
                    valtexSET(false);
                    valcheck_gpsSET(false);
                    valcheck_segSET(false);
                    valsliSET(0);
                    valswiSET(false);
                    segSET("");
                    q = 0;
                    colorSET(Colors.black);
                    resClient = "Sem categoria";
                  });
                }, Icons.home),
                Spacer(flex: 2),
                btnIcon(context, (){
                  Navigator.pushNamed(context, "account");
                }, Icons.account_circle),
                Spacer(flex: 2),
              ],
            ),
          ),
        )
      );
  }

  Widget Swi(){
    return Switch(
      value: valswi, 
      onChanged: (nov){
        setState(() {
          valswiSET(nov);
          print(valswiGET());
        });
      }
    );
  }

  Widget CheckSeg() {
    return Checkbox(
      value: valcheck_seg,
      onChanged: (valor){
        setState(() {
          valcheck_segSET(valor!);
          print(valcheck_segGET());
        });
      },
    );
  }

  Widget CheckGps() {
    return Checkbox(
      value: valcheck_gps,
      onChanged: (valor){
        setState(() {
          valcheck_gpsSET(valor!);
          print(valcheck_gpsGET());
        });
      },
    );
  }

  Widget Sli() {
    return Slider(
      value: valsli,
      min: 0,
      max: 30,
      onChanged: (valor) {
        setState(() {
          valsliSET(valor);
          double sli = valsliGET();
          int out = sli.toInt();
          q = out;
          print(out);
        });
      },
  );
  }

  Widget Segmented() {
    return SegmentedButton<String>(
      selected: {seg},
      segments: [
        ButtonSegment(value: "CE", label: Text("Carro Econômico")),
        ButtonSegment(value: "SUV", label: Text("SUV")),
        ButtonSegment(value: "CL", label: Text("Carro de luxo")),
      ],
      onSelectionChanged: (selecionado) {
        Altop(selecionado.first);
      },
    );
  }

}