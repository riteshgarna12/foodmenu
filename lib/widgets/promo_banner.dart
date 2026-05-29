import 'package:flutter/material.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,

      width: double.infinity,

      padding: const EdgeInsets.all(28),

      decoration: BoxDecoration(
        gradient:
            const LinearGradient(
          colors: [
            Color(0xff6C63FF),
            Color(0xff8E85FF),
          ],
        ),

        borderRadius:
            BorderRadius.circular(40),

        boxShadow: [
          BoxShadow(
            color:
                Colors.deepPurple.withOpacity(
              0.3,
            ),

            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          const Text(
            "50% OFF",
            style: TextStyle(
              color: Colors.white,
              fontSize: 52,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Enjoy delicious meals\nat half price today",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 24,
              height: 1.5,
            ),
          ),

          const Spacer(),

          SizedBox(
            height: 60,

            child: ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.white,

                foregroundColor:
                    Colors.black,

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),

              onPressed: () {},

              child: const Text(
                "Order Now",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}