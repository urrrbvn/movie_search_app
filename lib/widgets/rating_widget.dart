import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  final double rating;
  final double maxRating;
  final int starCount;
  final double size;
  final Color activeColor;
  final Color inactiveColor;

  const RatingWidget({
    Key? key,
    required this.rating,
    this.maxRating = 10.0,
    this.starCount = 5,
    this.size = 20.0,
    this.activeColor = Colors.amber,
    this.inactiveColor = Colors.grey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final normalizedRating = (rating / maxRating) * starCount;
    final fullStars = normalizedRating.floor();
    final hasHalfStar = normalizedRating - fullStars >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(starCount, (index) {
        if (index < fullStars) {
          return Icon(
            Icons.star,
            color: activeColor,
            size: size,
          );
        } else if (index == fullStars && hasHalfStar) {
          return Icon(
            Icons.star_half,
            color: activeColor,
            size: size,
          );
        } else {
          return Icon(
            Icons.star,
            color: inactiveColor,
            size: size,
          );
        }
      }),
    );
  }
}

class RatingBar extends StatelessWidget {
  final double rating;
  final double maxRating;
  final double height;
  final Color activeColor;
  final Color inactiveColor;

  const RatingBar({
    Key? key,
    required this.rating,
    this.maxRating = 10.0,
    this.height = 8.0,
    this.activeColor = Colors.amber,
    this.inactiveColor = Colors.grey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = (rating / maxRating).clamp(0.0, 1.0);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: inactiveColor,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: percentage,
        child: Container(
          decoration: BoxDecoration(
            color: activeColor,
            borderRadius: BorderRadius.circular(height / 2),
          ),
        ),
      ),
    );
  }
}
