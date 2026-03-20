import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {

  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final icons = [
      Icons.home_outlined,
      Icons.grid_view_outlined,
      Icons.favorite_border,
      Icons.person_outline
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: const Color(0xff0D3B66),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            icons.length,
                (index) => GestureDetector(
              onTap: () => onTap(index),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? Colors.white
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icons[index],
                  color: currentIndex == index
                      ? const Color(0xff0D3B66)
                      : Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}