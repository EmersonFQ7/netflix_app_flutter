import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart'; // Importamos la pantalla principal que creaste

void main() {
  // Asegura que la barra de estado del celular (donde sale la batería y la hora) sea transparente
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix Clone',
      debugShowCheckedModeBanner: false, // Quita la etiqueta roja de "Debug" en la esquina
      
      // Configuramos el tema oscuro por defecto para toda la aplicación
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.black, // Fondo negro oficial
      ),
      
      // Definimos la pantalla de inicio
      home: const HomeScreen(),
    );
  }
}