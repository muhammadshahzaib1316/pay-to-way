import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff662AB2),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('asset/images/splash.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Main Menu",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Edit Menu",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: ListView(
                    children: [
                      const Text(
                        "Main Menu",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GridView.count(
                        crossAxisCount: 4,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.75,
                        children: const [
                          MenuItem(icon: Icons.send, label: "Transfer"),
                          MenuItem(icon: Icons.phone_android, label: "Top Up"),
                          MenuItem(icon: Icons.download, label: "Withdraw"),
                          MenuItem(icon: Icons.request_page, label: "Request"),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Payment List",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GridView.count(
                        crossAxisCount: 4,
                        childAspectRatio: 0.75,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 10,
                        children: const [
                          MenuItem(
                            icon: Icons.data_usage,
                            label: "Pulsa & Data",
                          ),
                          MenuItem(icon: Icons.flash_on, label: "Electricity"),
                          MenuItem(
                            icon: Icons.confirmation_number,
                            label: "Online Ticket",
                          ),
                          MenuItem(icon: Icons.school, label: "Education"),
                          MenuItem(icon: Icons.shield, label: "Insurance"),
                          MenuItem(icon: Icons.trending_up, label: "Invest"),
                          MenuItem(icon: Icons.tv, label: "TV & Cable"),
                          MenuItem(
                            icon: Icons.videogame_asset,
                            label: "Games Voucher",
                          ),
                          MenuItem(icon: Icons.payment, label: "E-Money"),
                          MenuItem(icon: Icons.water_drop, label: "Water"),
                          MenuItem(
                            icon: Icons.shopping_cart,
                            label: "E-Commerce",
                          ),
                          MenuItem(
                            icon: Icons.wifi_tethering,
                            label: "Streaming",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const MenuItem({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: const Color(0xffF0EBFA),
          child: Icon(icon, color: Color.fromARGB(255, 51, 51, 51), size: 20),
        ),
        const SizedBox(height: 8),
        Flexible(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
