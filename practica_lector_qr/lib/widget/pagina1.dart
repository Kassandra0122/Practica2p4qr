import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Pagina1> {
  bool ventana = false;
  void _MostrarDatos(String numeros) {
    TextEditingController nombre = TextEditingController();
    TextEditingController precio = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Datos del código QR"),
          content: SingleChildScrollView(),
          actions: <Widget>[
            TextButton(
              child: const Text("Cerrar"),
              onPressed: () {
                ventana = false;
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("QR con SQLite"),
        backgroundColor: const Color.fromARGB(255, 225, 100, 231),
      ),
      body: MobileScanner(
        onDetect: (capture) {
          print("Detectado");
          final barcode = capture.barcodes.first;
          final numeros = barcode.rawValue ?? 'Sin código';
          if (ventana) return;

          if (numeros != 'Sin código') {
            ventana = true;
            _MostrarDatos(numeros);
          }
        },
      ),
    );
  }
}
