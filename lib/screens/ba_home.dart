import 'package:flutter/material.dart';

class BAHomeScreem extends StatelessWidget {
  const BAHomeScreem({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ListTile(
            title: Text(
              "Hello, Faith",
              style: TextStyle(fontWeight: .w700, fontSize: 20),
            ),
            subtitle: Text("Here's whereyour money overview"),
            leading: CircleAvatar(
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
          ),

          SizedBox(height: 20),

          Container(
            margin: .symmetric(horizontal: 15),
            padding: .all(30),
            height: 200,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  Colors.blue.shade900,
                  const Color.fromARGB(255, 68, 70, 73),
                  Colors.blue.shade100,
                  Colors.blue.shade100,
                ],
                center: AlignmentGeometry.bottomCenter,
                radius: 5,
              ),
              borderRadius: .all(Radius.circular(20)),
            ),
            child: Column(
              mainAxisAlignment: .spaceEvenly,
              crossAxisAlignment: .start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Total Balance",
                          style: TextStyle(
                            color: Colors.grey.shade300,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.visibility_off, color: Colors.grey.shade300),
                      ],
                    ),
                    Container(
                      padding: .symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: <Widget>[
                          Text(
                            "USD",
                            style: TextStyle(fontSize: 20, fontWeight: .bold),
                          ),
                          Icon(Icons.keyboard_arrow_down, size: 30),
                        ],
                      ),
                    ),
                  ],
                ),

                Text(
                  '\$ 245, 850.00',
                  style: TextStyle(
                    fontSize: 40,

                    color: Colors.white,
                    fontWeight: .bold,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "Account Number: 7046 111023",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: .w500,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.copy, color: Colors.white),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              children: <Widget>[
                BtnChip(icons: Icons.send, label: "Send"),
                BtnChip(icons: Icons.add, label: "Add Money"),
                BtnChip(icons: Icons.cyclone_outlined, label: "Bill"),
                BtnChip(icons: Icons.drag_indicator_outlined, label: "more"),
              ],
            ),
          ),

          Padding(
            padding: .symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Quick Send",
                  style: TextStyle(fontSize: 25, fontWeight: .w700),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View All",
                    style: TextStyle(fontSize: 20, color: Colors.blue),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              scrollDirection: .horizontal,
              child: Row(
                children: [
                  QuickSendchip(label: "Ayo", image: "assets/images/pic2.jpg"),
                  QuickSendchip(
                    label: "favour",
                    image: "assets/images/pic1.jpg",
                  ),
                  QuickSendchip(
                    label: "Daniel",
                    image: "assets/images/pic3.jpg",
                  ),
                  QuickSendchip(
                    label: "Faridah",
                    image: "assets/images/pic4.jpg",
                  ),
                  QuickSendchip(
                    label: "Ubadah",
                    image: "assets/images/pic5.jpg",
                  ),
                  QuickSendchip(label: "Akin", image: "assets/images/pic6.jpg"),
                ],
              ),
            ),
          ),
          Padding(
            padding: .symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Recent Send",
                  style: TextStyle(fontSize: 25, fontWeight: .w700),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "View All",
                    style: TextStyle(fontSize: 20, color: Colors.blue),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: .symmetric(horizontal: 20),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: .spaceEvenly,
                  children: <Widget>[
                    Container(
                      padding: .symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey,

                        borderRadius: .circular(20),
                      ),
                      child: Text("Newest"),
                    ),
                    Container(
                      padding: .symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black,

                        borderRadius: .circular(20),
                      ),
                      child: Text(
                        "This Week",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Container(
                      padding: .symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey,

                        borderRadius: .circular(20),
                      ),
                      child: Text("Last Week"),
                    ),
                    Container(
                      padding: .symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey,

                        borderRadius: .circular(20),
                      ),
                      child: Text("6 Months"),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                TransactionCard(
                  amount: 3000,
                  title: "Akin",
                  subtitle: "07-05-2026",
                ),
                SizedBox(height: 10),
                TransactionCard(
                  amount: 4000,
                  title: "Glory",
                  subtitle: "07-05-2026",
                  isPositive: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BtnChip extends StatelessWidget {
  final IconData? icons;
  final String? label;
  const BtnChip({super.key, required this.icons, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: .symmetric(vertical: 20),
        child: Column(
          children: <Widget>[
            Container(
              width: 70,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(color: Colors.black, style: .solid),
              ),
              child: Icon(icons, size: 30),
            ),
            Text(label!),
          ],
        ),
      ),
    );
  }
}

class QuickSendchip extends StatelessWidget {
  final String? image;
  final String? label;
  const QuickSendchip({super.key, required this.label, this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .symmetric(vertical: 10, horizontal: 10),
      child: Column(
        children: <Widget>[
          CircleAvatar(radius: 30, backgroundImage: AssetImage(image!)),
          Text(label!),
        ],
      ),
    );
  }
}

class TransactionCard extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final double? amount;
  final bool isPositive;

  const TransactionCard({
    super.key,
    required this.amount,
    required this.title,
    required this.subtitle,
    this.isPositive = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      iconColor: Colors.black,
      tileColor: Colors.grey.shade200,
      // style:,
      leading: ClipRRect(
        borderRadius: .all(.circular(10)),
        // clipBehavior: ,
        child: Icon(isPositive ? Icons.trending_up : Icons.trending_down),
      ),
      title: Text(title!, style: TextStyle(fontSize: 20, fontWeight: .w700)),
      subtitle: Text(subtitle!, style: TextStyle(fontSize: 15)),
      trailing: Text(
        isPositive ? "+$amount" : "-$amount",
        style: TextStyle(
          color: isPositive ? Colors.green : Colors.red,
          fontSize: 20,
        ),
      ),
    );
  }
}
