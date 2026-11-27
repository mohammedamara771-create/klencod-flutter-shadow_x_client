import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';

void main() {
  runApp(const ShadowX());
}

const green = Color(0xFF00FF87);
const background = Color(0xFF080C0B);
const card = Color(0xFF111A17);

class ShadowX extends StatelessWidget {
  const ShadowX({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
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
  Map<String, String> results = {};

  Future<void> startScan() async {
    setState(() {
      scanning = true;
      results.clear();
    });

    try {
      final info = await DeviceInfoPlugin().androidInfo;

      results = {
        "Manufacturer": info.manufacturer,
        "Brand": info.brand,
        "Model": info.model,
        "Device": info.device,
        "Android Version": info.version.release,
        "SDK Version": info.version.sdkInt.toString(),
        "Processor": info.supportedAbis.join(", "),
        "Physical Device": info.isPhysicalDevice ? "YES" : "NO",
      };
    } catch (e) {
      results = {"Error": e.toString()};
    }

    setState(() {
      scanning = false;
    });
  }

  Widget resultCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: green.withOpacity(.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: green,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 7),
          SelectableText(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget module(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: green.withOpacity(.2)),
      ),
      child: ListTile(
        leading: Icon(icon, color: green),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        centerTitle: true,
        title: const Text(
          "SHADOW X",
          style: TextStyle(
            color: green,
            letterSpacing: 4,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: green),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.security,
                    color: green,
                    size: 65,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "ANDROID SECURITY SCANNER",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    scanning ? "SCANNING..." : "SYSTEM READY",
                    style: const TextStyle(color: green),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: scanning ? null : startScan,
                    icon: const Icon(Icons.radar),
                    label: Text(
                      scanning ? "PLEASE WAIT" : "START SCAN",
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 55),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "DEVICE INFORMATION",
              style: TextStyle(
                color: green,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            if (results.isEmpty && !scanning)
              const Text(
                "Press START SCAN to inspect this device.",
                style: TextStyle(color: Colors.white70),
              ),

            if (scanning)
              const Center(
                child: CircularProgressIndicator(color: green),
              ),

            ...results.entries.map(
              (entry) => resultCard(entry.key, entry.value),
            ),

            const SizedBox(height: 20),

            const Text(
              "SECURITY MODULES",
              style: TextStyle(
                color: green,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            module("APPLICATION ANALYSIS", Icons.apps),
            module("PERMISSIONS ANALYSIS", Icons.verified_user),
            module("NETWORK INFORMATION", Icons.wifi),
            module("SECURITY REPORTS", Icons.description),

          ],
        ),
      ),
    );
  }
}