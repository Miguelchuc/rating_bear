import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  StateMachineController? controller;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  SMINumber? numLook;

  int selectedStars = 0;

  void _onInit(Artboard artboard) {
    controller = StateMachineController.fromArtboard(artboard, "Login Machine");

    if (controller == null) return;
    artboard.addController(controller!);

    trigSuccess = controller!.findSMI("trigSuccess");
    trigFail = controller!.findSMI("trigFail");
    numLook = controller!.findSMI("numLook");

    numLook?.value = 50; // Mirada neutral al activar las estrellas
  }

  void onStarTap(int index) {
    bool activating = false;
    setState(() {
      // Si la estrella ya está seleccionada, la desactivamos
      if (selectedStars == index) {
        selectedStars = index - 1; // desactiva la estrella tocada
        activating = false;
      } else {
        selectedStars = index; // activa hasta la estrella tocada
        activating = true;
      }
    });

    // Actualizamos la mirada del oso
    numLook?.value = (selectedStars / 5 * 100);

    // Activamos las animaciones según si activamos o desactivamos estrellas
    if (activating) {
      // Al activar una estrella
      if (selectedStars <= 2) {
        trigFail?.fire();
      } else if (selectedStars >= 4) {
        trigSuccess?.fire();
      }
    } else {
      // Al desactivar una estrella
      if (selectedStars < 2) {
        trigFail?.fire();
      } else if (selectedStars >= 3) {
        trigSuccess?.fire();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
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

                const SizedBox(height: 20),

                // generar las estrellas usando la libreria rate_in_stars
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
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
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
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
