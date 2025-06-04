import 'package:flutter/material.dart';

class BackgroundImage extends StatelessWidget {
  const BackgroundImage({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO: Envolver en un Expanded para que la imagen se
    //pueda ajustar adecuadamente al espacio dado
    return Expanded(
      child: Container(
        decoration: buildBoxDecoration(),
        child: Container(
          constraints: BoxConstraints(maxWidth: 400),
          child: Align(
            alignment: Alignment.topLeft, // Cambiado a la esquina superior izquierda
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Image(
                image: AssetImage('g110.png'),
                width: 400,
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration buildBoxDecoration() => BoxDecoration(
    image: DecorationImage(
      image: AssetImage('Apoyos-1.jpeg'),
      fit: BoxFit.cover,
    ),
  );
}