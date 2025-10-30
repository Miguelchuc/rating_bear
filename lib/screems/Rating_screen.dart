import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  Artboard? _artboard;
  StateMachineController? controller;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  SMINumber? numLook;
  int selectedStars = 0;

  void _onInit(Artboard artboard) {
    _artboard = artboard;
    //iniciamos el controlador para cargar una animacion
    _initializeController();
  }

  void _initializeController() {
    // Reinicia el controlador actual
    if (controller != null) {
      _artboard!.removeController(controller!);
      controller!.dispose();
    }

    // Crea un nuevo controlador para poder cargar una nueva animacion eliminando la previa
    controller = StateMachineController.fromArtboard(
      _artboard!,
      "Login Machine",
    );

    if (controller != null) {
      _artboard!.addController(controller!);

      // Reconecta las animaciones después de reiniciar el controlador
      trigSuccess = controller!.findSMI("trigSuccess");
      trigFail = controller!.findSMI("trigFail");
      numLook = controller!.findSMI("numLook");

      numLook?.value = 50;
    }
  }

  void onStarTap(int index) {
    setState(() {
      selectedStars = index;
    });
    // Asegura que el artboard esté inicializado antes de proceder
    if (_artboard == null) return;

    // Reinicializa el controlador para asegurar un estado nuevo sin animaciones previas
    _initializeController();

    // Actualiza las animaciones inmediatamente con un nuevo controlador después de un breve retraso
    Future.delayed(const Duration(milliseconds: 1), () {
      numLook?.value = (selectedStars / 5 * 100);

      if (selectedStars <= 2) {
        trigFail?.fire();
      } else if (selectedStars >= 3) {
        trigSuccess?.fire();
      }
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 200,
                  child: RiveAnimation.asset(
                    "assets/animated_login_character.riv",
                    stateMachines: ["Login Machine"],
                    onInit: _onInit,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Enjoying the app?",
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "How many stars would you give your experience?",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),

                const SizedBox(height: 22),

                // generar las estrellas con los iconos de flutter dando propiedad de boton y ajenado un indice
                // que por medio de este detecta cuantas seleccionamos y las rellena de un color amarillo o gris
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return GestureDetector(
                      onTap: () => onStarTap(index + 1),
                      child: Icon(
                        Icons.star,
                        size: 40,
                        color: index < selectedStars
                            ? const Color.fromARGB(255, 248, 188, 9)
                            : const Color.fromARGB(255, 190, 167, 167),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text(
                    "Rate Now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text(
                        "No Thanks",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
