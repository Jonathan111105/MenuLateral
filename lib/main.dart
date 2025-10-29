import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

// 1. Convertimos Home a un StatefulWidget
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

// 2. Esta es la clase 'State' que maneja los cambios
class _HomeState extends State<Home> {
  // 3. Variable de estado para guardar el mensaje que se mostrará
  String _mensajeMostrado =
      "¡Hola! Desliza desde la izquierda para ver el menú.";

  // 4. Método para cambiar el mensaje y cerrar el drawer
  void _seleccionarOpcion(String mensaje) {
    setState(() {
      // setState() le dice a Flutter que la variable cambió
      // y que debe redibujar la pantalla.
      _mensajeMostrado = mensaje;
    });
    // Cierra el drawer
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi App'),
        backgroundColor: Colors.blueAccent,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.yellow,
                image: DecorationImage(
                  image: AssetImage('images/Tigre_de_Sumatra.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Text(
                "Opciones",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
            ),
            // 5. Conectamos los onTap al nuevo método
            // También actualicé los ítems según tu última captura
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Inicio'),
              onTap: () {
                _seleccionarOpcion('Esto es Inicio');
              },
            ),
            ListTile(
              leading: Icon(Icons.book), // Ícono para Catálogos
              title: Text('Catalogos'),
              onTap: () {
                _seleccionarOpcion('Estos son los Catálogos');
              },
            ),
            ListTile(
              leading: Icon(
                  Icons.shopping_cart), // Ícono para Compras
              title: Text('Compras'),
              onTap: () {
                _seleccionarOpcion('Aquí están tus Compras');
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text('Salir'),
              onTap: () {
                _seleccionarOpcion('¡Has salido de la app!');
              },
            ),
          ],
        ),
      ),
      // 6. El body ahora muestra la variable de estado
      body: Center(
        child: Text(
          _mensajeMostrado,
          style: TextStyle(fontSize: 20),
        ),
      ),
   );
  }
}