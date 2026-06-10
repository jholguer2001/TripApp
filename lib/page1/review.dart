import 'package:flutter/material.dart';

class Review extends StatelessWidget {
  final String pathImage;
  final String name;
  final String information;
  final String comment;
  final int stars; // 1. Añadimos el parámetro para las estrellas

  const Review({
    super.key, 
    required this.pathImage, 
    required this.name, 
    required this.information, 
    required this.comment,
    required this.stars, // 2. Lo requerimos en el constructor
  });

  // 3. Función auxiliar para generar las estrellas según el conteo
  List<Widget> _buildStars() {
    List<Widget> starList = [];
    for (int i = 0; i < 5; i++) {
      starList.add(
        Icon(
          Icons.star,
          size: 14.0,
          // Pinta de amarillo si está dentro del conteo, si no, un gris sutil
          color: i < stars ? const Color(0xFFF2C94C) : const Color(0xFFE0E0E0), 
        ),
      );
    }
    return starList;
  }

  @override
  Widget build(BuildContext context) {
    final photo = Container(
      margin: const EdgeInsets.only(
        top: 20,
        left: 20,
      ),
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(pathImage),
        ),
      ),
    );

    // Unimos el Nombre y las Estrellas en una sola fila horizontal
    final userNameAndStars = Container(
      margin: const EdgeInsets.only(left: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            name,
            textAlign: TextAlign.left,
            style: const TextStyle(
              fontFamily: 'SFProDisplay',
              fontSize: 15,
              color: Color(0XFF58595B),
              fontWeight: FontWeight.bold, // Le da mejor presencia al estar junto a las estrellas
            ),
          ),
          const SizedBox(width: 8), // Espacio entre el texto del nombre y las estrellas
          Row(children: _buildStars()), // Añadimos la lista de estrellas
        ],
      ),
    );

    final userInformation = Container(
      margin: const EdgeInsets.only(left: 20, top: 2),
      child: Text(
        information,
        textAlign: TextAlign.left,
        style: const TextStyle(
          fontFamily: 'SFProDisplay', // Corregido el typo 'SFProDisply,'
          fontWeight: FontWeight.bold,
          fontSize: 11,
          color: Color(0xFF939598),
        ),
      ),
    );

    final userComment = Container(
      margin: const EdgeInsets.only(left: 20, top: 2),
      child: Text(
        comment,
        textAlign: TextAlign.left,
        style: const TextStyle(
          fontFamily: 'SFProDisplay',
          fontSize: 11,
          color: Color(0XFF231F20),
        ),
      ),
    );

    final userDetails = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        userNameAndStars, // Cambiado por la nueva fila que incluye estrellas
        userInformation,
        userComment,
      ],
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // Alinea la foto y el texto arriba
      children: [
        photo,
        Expanded(child: userDetails), // Evita que textos largos rompan la pantalla
      ],
    );
  }
}