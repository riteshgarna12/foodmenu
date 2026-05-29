import 'package:flutter/material.dart';

class ProfileScreen
    extends StatelessWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 60,
              backgroundColor:
                  Theme.of(context)
                      .primaryColor,

              child: const Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Alex Johnson",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "alex@gmail.com",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 40),

            profileTile(
              Icons.location_on,
              "Delivery Address",
            ),

            profileTile(
              Icons.payment,
              "Payment Methods",
            ),

            profileTile(
              Icons.history,
              "Order History",
            ),

            profileTile(
              Icons.settings,
              "Settings",
            ),
          ],
        ),
      ),
    );
  }

  Widget profileTile(
    IconData icon,
    String title,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 20,
      ),

      padding:
          const EdgeInsets.all(22),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(24),

        color: Colors.white,
      ),

      child: Row(
        children: [
          Icon(icon),

          const SizedBox(width: 20),

          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
          ),
        ],
      ),
    );
  }
}