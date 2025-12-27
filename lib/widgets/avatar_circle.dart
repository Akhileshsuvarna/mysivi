import 'package:flutter/material.dart';

class AvatarCircle extends StatelessWidget {
  final String name;
  final double radius;
  final Color colourId;

  const AvatarCircle({super.key, required this.name, this.radius = 24,this.colourId = Colors.purple});

  @override
  Widget build(BuildContext context) {
    String initials = name.isNotEmpty ? name[0].toUpperCase() : "?";
    if (name.split(' ').length > 1) {
      initials = name.split(' ').take(1).map((e) => e[0].toUpperCase()).join();
    }
    return Row(
      children: [
        Stack(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colourId.withOpacity(0.85),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
