import 'package:flutter/material.dart';

void main() {
  runApp(const ShadowX());
}

class ShadowX extends StatelessWidget {
  const ShadowX({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080C0B),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF87),
        ),
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  bool scanning = false;
  String status = "SYSTEM READY";

  void startScan() async {
    setState(() {
      scanning = true;
      status = "SCANNING DEVICE...";
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      scanning = false;
      status = "SCAN COMPLETED";
    });
  }

  Widget menuCard(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF111A17),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF00FF87).withOpacity(.25),
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF00FF87)),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Color(0xFF00FF87),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF080C0B),
        title: const Text(
          "SHADOW X",
          style: TextStyle(
            color: Color(0xFF00FF87),
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF111A17),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color(0xFF00FF87),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.security,
                    size: 65,
                    color: Color(0xFF00FF87),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "ANDROID SECURITY",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    status,
                    style: const TextStyle(
                      color: Color(0xFF00FF87),
                    ),
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton.icon(
                    onPressed: scanning ? null : startScan,
                    icon: const Icon(Icons.radar),
                    label: Text(
                      scanning ? "SCANNING..." : "START SCAN",
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00FF87),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 52),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "SECURITY MODULES",
              style: TextStyle(
                color: Color(0xFF00FF87),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            menuCard("DEVICE INFORMATION", Icons.phone_android),
            menuCard("APPLICATION ANALYSIS", Icons.apps),
            menuCard("PERMISSIONS ANALYSIS", Icons.verified_user),
            menuCard("NETWORK INFORMATION", Icons.wifi),
            menuCard("SECURITY REPORTS", Icons.description),
          ],
        ),
      ),
    );
  }
}