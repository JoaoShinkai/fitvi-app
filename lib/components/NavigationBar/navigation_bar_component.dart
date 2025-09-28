import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationBarComponent extends StatelessWidget {
  const NavigationBarComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.toNamed('/trainings'),
            icon: const Icon(
              Icons.house_outlined,
              color: Color(0xFF1abc9c),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.line_axis_rounded,
              color: Color(0xFF1abc9c),
            ),
          ),
          IconButton(
            onPressed: () => Get.toNamed('/profile'),
            icon: const Icon(
              Icons.person_2_outlined,
              color: Color(0xFF1abc9c),
            ),
          ),
        ],
      ),
    );
  }
}
