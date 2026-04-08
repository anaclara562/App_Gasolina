// IMPORTS - material
import 'package:flutter/material.dart';

// ETAPA 1 - Esqueleto da tela
// Objetivo: entender a estrutura de um app Fluuter


void main() => runApp(MaterialApp(
  home: AppGasolina(),
));

class AppGasolina extends StatefulWidget {
  @override
  _AppGasolinaState createState() => _AppGasolinaState();
}

class _AppGasolinaState extends State<AppGasolina> {

  final TextEditingController _gasolinaController = TextEditingController();
  final TextEditingController _etanolController = TextEditingController();

  String _resultado = '';

  static const Color corFundo = Color.fromARGB(255, 255, 200, 240);
  static const Color corCard = Color.fromARGB(255, 60, 0, 44);
  static const Color corPrimaria = Color.fromARGB(255, 255, 0, 187);
  static const Color corSecundaria = Color.fromARGB(255, 255, 129, 221);
  static const Color corTexto = Color.fromARGB(255, 251, 219, 242);
  static const Color corTextoRosa = Color.fromARGB(255, 233, 155, 212);
  static const Color corBorda = Color.fromARGB(255, 190, 0, 140);

  void calcular() {
    final double etanol = double.tryParse(_etanolController.text) ?? 0;
    final double gasolina = double.tryParse(_gasolinaController.text) ?? 0;
    final double proporcao = gasolina / etanol;

    if (etanol <= 0 && gasolina <= 0) {
      setState((){
        _resultado = "Informe o valor dos combustíveis";
      });
      return;
      } else if (etanol < 0 || gasolina < 0 ) {
        setState((){
        _resultado = "Informe o valor dos combustíveis";
      }); 
    return;
    }

    setState(() {
      if (proporcao <= 0.7) {
        _resultado =
            "Abasteça com Etanol ⛽🩷\n";
      } else {
        _resultado =
            "Abasteça com Gasolina ⛽💜\n";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _AppGasolinaState.corFundo,

      appBar: AppBar(
        backgroundColor: _AppGasolinaState.corCard,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "⛽ Calculadora de Combustível ⛽",
          style: TextStyle(
            color: _AppGasolinaState.corSecundaria,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            Text(
              "Descubra qual combustível compensa!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: _AppGasolinaState.corPrimaria,
              ),
            ),

            SizedBox(height: 30),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _AppGasolinaState.corCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _AppGasolinaState.corBorda),
              ),
              child: Text(
                "Informe o preço dos combustíveis:",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: _AppGasolinaState.corTextoRosa,
                ),
              ),
            ),

            SizedBox(height: 28),

            _buildCampo(
              controller: _gasolinaController,
              label: "Preço da Gasolina",
              icone: Icons.local_gas_station,
            ),

            SizedBox(height: 16),

            _buildCampo(
              controller: _etanolController,
              label: "Preço do Etanol",
              icone: Icons.local_gas_station,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcular,
              style: ElevatedButton.styleFrom(
                backgroundColor: _AppGasolinaState.corPrimaria,
                foregroundColor: _AppGasolinaState.corTexto,
                padding: EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                "Calcular",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),

            SizedBox(height: 20),

            if (_resultado.isNotEmpty)
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _AppGasolinaState.corCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _AppGasolinaState.corBorda),
                ),
                child: Column(
                  children: [
                    Text(
                      "Resultado:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _AppGasolinaState.corPrimaria,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      _resultado,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: _AppGasolinaState.corPrimaria,
                      ),
                    ),
                  ],
                ),
              ),

            SizedBox(height: 10),

            Text(
              "Etanol compensa se seu valor for menor ou igual a 70% do valor da gasolina",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: _AppGasolinaState.corBorda,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampo({
    required TextEditingController controller,
    required String label,
    required IconData icone,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(
        color: _AppGasolinaState.corTexto, 
        fontSize: 16
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: _AppGasolinaState.corBorda
        ),
        prefixIcon: Icon(
          icone, 
          color: _AppGasolinaState.corPrimaria,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: _AppGasolinaState.corBorda, 
            width: 1.5
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: _AppGasolinaState.corPrimaria,
            width: 2
          ),
        ),
        filled: true,
        fillColor: _AppGasolinaState.corSecundaria,
      ),
    );
  }
}