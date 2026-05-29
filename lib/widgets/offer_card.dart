import 'package:flutter/material.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260,

      width: double.infinity,

      padding: const EdgeInsets.all(30),

      decoration: BoxDecoration(
        gradient:
            const LinearGradient(
          colors: [
            Color(0xff6C63FF),
            Color(0xff8E85FF),
          ],
        ),

        borderRadius:
            BorderRadius.circular(36),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          const Text(
            "50% OFF",
            style: TextStyle(
              color: Colors.white,
              fontSize: 46,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            "Enjoy your favorite food\nwith huge discounts",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 20,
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