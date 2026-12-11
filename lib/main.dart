/*CREA UNA APP QUE PERMITA DETERMINAR SI UNA CONTRASEÑA ES VALIDA 
LA APP DEBE RECIBIR UNA CONTRASEÑA 
EL PROGRAMA DEBERÁ VALIDAR SI ES VALIDO CON UNA LISTA DE CONTRASEÑAS PREVIAMENTE CARGADA ([12345, CONTRASENIA, SEGURIDAD, ETC])*/

import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp6());
}

class MiApp6 extends StatelessWidget {
  const MiApp6({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("App 06"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.keyboard_rounded)),
        ],
      ),
      body: Column( children: [
        Text("Ingresar Contraseña"),
        inputContrasenia(),
        ElevatedButton(onPressed: ()=> inputContrasenia(), child: Text("Ingresar"))
      ],),
    );
  }
}

TextEditingController _contrasenia = TextEditingController();

Widget inputContrasenia() {
  return (TextField(
    controller: _contrasenia,
    style: TextStyle(
      fontSize: 20,
      color: const Color.fromARGB(255, 28, 15, 212),
    ),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Contraseña"),
    ),
  ));
}