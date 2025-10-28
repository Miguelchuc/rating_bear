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

  int rating = 0;
  int previousRating = 0;

  final titleCtrl = TextEditingController();
  final commentCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: const Text("Calificación")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Rive Model
            SizedBox(
              height: 200,
              child: RiveAnimation.asset(
                "assets/animated_login_character.riv",
                stateMachines: ["Login Machine"],
                onInit: (artboard) {
                  controller = StateMachineController.fromArtboard(
                    artboard,
                    "Login Machine",
                  );
                  if (controller == null) return;
                  artboard.addController(controller!);

                  trigSuccess = controller!.findSMI("trigSuccess");
                  trigFail = controller!.findSMI("trigFail");
                },
              ),
            ),

            const SizedBox(height: 20),

            // generar las estrellas usando la libreria rate_in_stars
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starValue = index + 1;
                return IconButton(
                  iconSize: 40,
                  onPressed: () {
                    setState(() {
                      previousRating = rating;
                      rating = starValue;

                      if (rating > previousRating) {
                        trigSuccess?.fire();
                      } else if (rating < previousRating) {
                        trigFail?.fire();
                      }
                    });
                  },
                  icon: Icon(
                    Icons.star,
                    color: starValue <= rating ? Colors.amber : Colors.grey,
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: ""),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: commentCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "whith how many stras do you rate your experience.",
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("?"),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: const Text("Ahora no"),
            ),
          ],
        ),
      ),
    );
  }
}
