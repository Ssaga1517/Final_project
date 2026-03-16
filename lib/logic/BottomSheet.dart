
//هنا حاولت اعمل clear code بس فشلت

import 'dart:developer';
import 'package:flutter/material.dart';

class BookDetailsSheet extends StatelessWidget {
  final String imagePath;
  final String title;
  final String price;
  final String description;

  const BookDetailsSheet({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
    this.description =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac.',
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              .start,
          children: [
            Center(

              child: Container(
                width: 237,
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const Icon(Icons.favorite_rounded, color: Colors.deepPurple),
              ],
            ),
            const SizedBox(height: 10),
            Image.asset(
              'Image/images/Frame.png',
              width: 80,
            ), // لو دي صورة النجوم الثابتة
            const SizedBox(height: 15),
            Text(
              description,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            const SizedBox(height: 20),
            const Text(
              'Review',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            // صف النجوم والتقييم
            const Row(
              children: [
                Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                Icon(Icons.star, color: Colors.yellowAccent, size: 20),
                Icon(Icons.star, color: Colors.black, size: 20),
                SizedBox(width: 8),
                Text('(4.0)', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                // جزء الـ Counter
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => log('Remove Item'),
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      const Text(
                        '1',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () => log('Add Item'),
                        icon: const Icon(
                          Icons.add_circle,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(), // بياخد المسافة اللي في النص تلقائياً
                Text(
                  '\$$price', // السعر متغير
                  style: const TextStyle(
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  // عشان الزرار ياخد مساحة مناسبة
                  child: ElevatedButton(
                    onPressed: () => log('Continue'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Continue shopping",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => log('View cart'),
                  child: const Text(
                    'View cart',
                    style: TextStyle(color: Colors.deepPurple),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
