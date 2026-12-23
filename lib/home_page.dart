import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<({int nilai, DateTime tanggal})> listNilai = [
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
    (nilai: 140, tanggal: DateTime(2023, 1, 1)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CircleAvatar(
          backgroundColor: Colors.blue,
          child: Text('A', style: TextStyle(color: Colors.white)),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "Welcome",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                Text(
                  "I Putu Gde Aditya Stiti Adnyana",
                  style: TextStyle(fontSize: 12),
                ),
                Text("103082400005", style: TextStyle(fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            heroCard(context),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Row(
                children: [
                  Text(
                    "Riwayat Tes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: listNilai.length,
                itemBuilder: (context, index) {
                  final item = listNilai[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text("Tanggal Tes: "),
                            Text(
                              "${item.tanggal.day}/${item.tanggal.month}/${item.tanggal.year}",
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Text("Nilai: "),
                            Text("${item.nilai}"),
                          ],
                        ),
                        const Divider(color: Colors.grey, thickness: 1),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget heroCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width,
      height: 150,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue,
            Colors.lightBlue,
            Colors.deepPurple,
            Colors.purple,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Status tes TOEFL Anda:",
              style: TextStyle(color: Colors.white),
            ),
            Text(
              "LULUS",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Listening", style: TextStyle(color: Colors.white)),
                    Text("80", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Structure", style: TextStyle(color: Colors.white)),
                    Text("80", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Reading", style: TextStyle(color: Colors.white)),
                    Text("90", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
