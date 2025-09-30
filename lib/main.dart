import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  // Inicializar el binding de Flutter para poder usar flutter_native_splash
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  
  // Preservar la pantalla de splash nativa mientras se carga la app
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  // Ejecutar la aplicación
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Splash Demo', // Título de la aplicación
      theme: ThemeData(
        // Configurar esquema de colores basado en azul
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true, // Usar Material Design 3
      ),
      // Pantalla inicial es la pantalla de splash personalizada
      home: const SplashScreen(),
    );
  }
}

// Pantalla de splash personalizada con animaciones
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  // Controlador para las animaciones
  late AnimationController _animationController;
  // Animación de desvanecimiento (fade in)
  late Animation<double> _fadeAnimation;
  // Animación de escala (zoom in)
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Configurar controlador de animaciones con duración de 2 segundos
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this, // Usar TickerProviderStateMixin
    );
    
    // Configurar animación de desvanecimiento (de transparente a opaco)
    _fadeAnimation = Tween<double>(
      begin: 0.0, // Comienza invisible
      end: 1.0,   // Termina completamente visible
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut, // Curva suave de entrada y salida
    ));
    
    // Configurar animación de escala (de pequeño a tamaño normal)
    _scaleAnimation = Tween<double>(
      begin: 0.5, // Comienza a la mitad del tamaño
      end: 1.0,   // Termina en tamaño completo
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut, // Efecto elástico al final
    ));
    
    // Iniciar las animaciones
    _animationController.forward();
    
    // Simular tiempo de carga y navegar a la pantalla principal
    Future.delayed(const Duration(seconds: 3), () {
      // Remover la pantalla de splash nativa
      FlutterNativeSplash.remove();
      // Navegar a la pantalla principal reemplazando la actual
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MyHomePage(title: 'Hola Mundo')),
      );
    });
  }

  @override
  void dispose() {
    // Liberar recursos del controlador de animaciones
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Fondo con gradiente celeste de tres colores
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,    // Comienza en esquina superior izquierda
            end: Alignment.bottomRight,  // Termina en esquina inferior derecha
            colors: [
              Color(0xFF87CEEB), // Celeste claro
              Color(0xFF4682B4), // Azul acero
              Color(0xFF1E90FF), // Azul dodger
            ],
            stops: [0.0, 0.5, 1.0], // Distribución de colores (0%, 50%, 100%)
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _animationController, // Usar el controlador de animaciones
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation, // Aplicar animación de desvanecimiento
                child: ScaleTransition(
                  scale: _scaleAnimation, // Aplicar animación de escala
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // Centrar verticalmente
                    children: [
                      // Contenedor con el texto "Hola Mundo"
                      Container(
                        padding: const EdgeInsets.all(20), // Espaciado interno
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9), // Fondo blanco semi-transparente
                          borderRadius: BorderRadius.circular(20), // Bordes redondeados
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2), // Sombra suave
                              blurRadius: 20, // Desenfoque de la sombra
                              offset: const Offset(0, 10), // Desplazamiento de la sombra
                            ),
                          ],
                        ),
                        child: const Text(
                          'Hola Mundo', // Texto principal de la pantalla de splash
                          style: TextStyle(
                            fontSize: 32, // Tamaño de fuente grande
                            fontWeight: FontWeight.bold, // Texto en negrita
                            color: Color(0xFF1E90FF), // Color azul dodger
                            letterSpacing: 2, // Espaciado entre letras
                          ),
                        ),
                      ),
                      const SizedBox(height: 30), // Espaciado entre elementos
                      // Indicador de carga circular
                      const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white), // Color blanco
                        strokeWidth: 3, // Grosor de la línea
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// Pantalla principal de la aplicación con diseño moderno y colores llamativos
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // Título de la pantalla que se muestra en la AppBar
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0; // Contador que se incrementa al presionar el botón

  // Función para incrementar el contador
  void _incrementCounter() {
    setState(() {
      // setState() notifica a Flutter que el estado ha cambiado
      // y necesita reconstruir la interfaz para mostrar los nuevos valores
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E90FF), // Fondo azul dodger
        foregroundColor: Colors.white, // Texto e iconos en blanco
        title: Text(widget.title), // Título de la pantalla
        centerTitle: true, // Centrar el título
        elevation: 0, // Sin sombra
      ),
      // Cuerpo principal con imagen centrada tamaño mediano y texto encima
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF87CEEB),
              Color(0xFFE0F6FF),
              Color(0xFFFFFFFF),
            ],
            stops: [0.0, 0.7, 1.0],
          ),
        ),
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Imagen en tamaño mediano centrada
              Image.asset(
                'assets/background.png',
                width: 320,
                fit: BoxFit.contain,
              ),
              const Text(
                'Hola Mundo',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                  shadows: [
                    Shadow(
                      color: Colors.black54,
                      offset: Offset(0, 1),
                      blurRadius: 4,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
