// IMPORTS - material
import 'package:flutter/material.dart';

// ETAPA 1 - Esqueleto da tela
// Objetivo: entender a estrutura de um app Fluuter

void main() => runApp(MaterialApp (
  home: AppGasolina(),
));

class AppGasolina extends StatelessWidget {


  String _resultado = ' ';
  void _calcular(){


  }
  @override
  Widget build(BuildContext context) {
    // Esqueleto viasual da tela -como a tag <html>
    return Scaffold( 
      // local onde ficarão a maioria dos nossos elementos

      // semelhante ao header
      appBar: AppBar (
        title: Text("Calculadora de Gasolina"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            //aqui é onde estarão nossos elementos/widgets
            Text(
              "Descubra qual combustível compensa!",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 30),
            Text(
              "Informe o valor de cada combustível:",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),

            // Mulheres
            TextField(
              decoration: InputDecoration(
                labelText: "Preço da Gasolina:",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),

            // Homens
            TextField(
              decoration: InputDecoration(
                labelText: "Preço do Álcool:",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calcular,
              child: Text("Calcular"),
            ),
            SizedBox(height: 36),
            Text(
              _resultado,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
