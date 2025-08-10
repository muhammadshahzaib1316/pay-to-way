import 'package:cashtransferapp/menuscreen.dart';
import 'package:flutter/material.dart';

class homepage extends StatelessWidget {
  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> friends = [
      "asset/images/1.jpg",
      "asset/images/2.jpg",
      "asset/images/3.jpg",
      "asset/images/4.jpg",
      "asset/images/5.jpg",
      "asset/images/6.jpg",
      "asset/images/8.jpg",
    ];
    List<String> friendsname = [
      "Hamza",
      "Wasim",
      "Shoaib",
      "Sarim",
      "Anas",
      "Shahzeb",
      "Danish",
    ];

    return Scaffold(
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
                    Row(
                      children: [
                        Image.asset(
                          'asset/images/logo.png',
                          width: 100,
                          height: 100,
                          color: Color.fromARGB(255, 255, 255, 255),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "PAY TO WAY",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.star_rounded,
                        color: Colors.orange,
                      ),
                      label: const Text(
                        '1.972 Points',
                        style: TextStyle(color: Colors.black),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xffF0EBFA),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    "Your Balance",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Color.fromARGB(214, 0, 0, 0),
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "PKR 3442432",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                print('Transfer tapped');
                              },
                              child: const MenuButton(
                                icon: Icons.send,
                                label: "Transfer",
                              ),
                            ),
                            const MenuButton(
                              icon: Icons.phone_android,
                              label: "Top Up",
                            ),
                            const MenuButton(
                              icon: Icons.download,
                              label: "Withdraw",
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MenuScreen(),
                                  ),
                                );
                              },
                              child: const MenuButton(
                                icon: Icons.more_horiz,
                                label: "More",
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Send Again",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 80,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: friends.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: SizedBox(
                                  width: 60,
                                  child: Column(
                                    children: [
                                      CircleAvatar(
                                        radius: 25,
                                        backgroundImage: AssetImage(
                                          friends[index],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        friendsname[index],
                                        style: const TextStyle(fontSize: 12),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Latest Transaction",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const TransactionTile(
                          title: "Transfer",
                          amount: "-Pkr 600.000",
                          color: Colors.red,
                        ),
                        const TransactionTile(
                          title: "Top Up",
                          amount: "+Pkr 260.000",
                          color: Colors.green,
                        ),
                        const TransactionTile(
                          title: "Internet",
                          amount: "Pkr 350.000",
                          color: Colors.red,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.sync_alt_rounded,
                    color: Color.fromARGB(255, 39, 39, 39),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Home",
                    style: TextStyle(
                      color: Color.fromARGB(255, 39, 39, 39),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.assignment_outlined, color: Colors.grey),
                  SizedBox(height: 4),
                  Text(
                    "Report",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(width: 40),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.history, color: Colors.grey),
                  SizedBox(height: 4),
                  Text(
                    "History",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.person, color: Colors.grey),
                  SizedBox(height: 4),
                  Text(
                    "Profile",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color.fromARGB(255, 39, 39, 39),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IconButton(
          icon: const Icon(
            Icons.qr_code_scanner,
            color: Colors.white,
            size: 30,
          ),
          onPressed: () {},
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

class MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const MenuButton({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: const Color(0xffF0EBFA),
          child: Icon(icon, color: Color.fromARGB(255, 39, 39, 39)),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}

class TransactionTile extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;

  const TransactionTile({
    required this.title,
    required this.amount,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      subtitle: const Text("Yesterday - 12:03 AM"),
      trailing: Text(
        amount,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
