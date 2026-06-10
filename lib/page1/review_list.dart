import 'package:flutter/material.dart';
import 'review.dart';

class ReviewList extends StatelessWidget {
  const ReviewList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Review(
          pathImage: 'assets/images/girl.jpg', 
          name: 'Varuna Yasas', 
          information: '1 review • 5 photos', 
          comment: 'There is an amazing place in Sri Lanka',
          stars: 5, // 5 Estrellas
        ),
        Review(
          pathImage: 'assets/images/ann.jpg', 
          name: 'Ann Matthews', 
          information: '4 reviews • 12 photos', 
          comment: 'The views were breathtaking. Recommended!',
          stars: 4, // 4 Estrellas
        ),
        Review(
          pathImage: 'assets/images/people.jpg', 
          name: 'John Carson', 
          information: '2 reviews • 3 photos', 
          comment: 'Nice place, but a bit crowded during weekends.',
          stars: 3, // 3 Estrellas
        ),        
      ],
    );
  }
}