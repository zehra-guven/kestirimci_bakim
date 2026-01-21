import 'package:flutter/material.dart';
import 'package:kestirimci_bakim/models/machine.dart';
import 'package:kestirimci_bakim/pages/machine_detail_page.dart';
import 'package:kestirimci_bakim/services/machine_service.dart';
import 'package:kestirimci_bakim/shapes/oval_bottom_clipper.dart';

class MachinesPage extends StatelessWidget {
  const MachinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double headerHeight = 200;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= HEADER =================
            SizedBox(
              height: headerHeight,
              child: Stack(
                children: [
                  ClipPath(
                    clipper: OvalBottomClipper(),
                    child: Container(
                      height: headerHeight,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFFF6E31), Color(0xFF0099FF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 20,
                    bottom: 40,
                    child: Text(
                      "Makineler",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 36,
                    right: 16,
                    child: Column(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.add_circle_outline),
                          iconSize: 30,
                          color: Colors.white,
                        ),
                        const Text(
                          "Yeni Makine Ekle",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= CONTENT (JSON) =================
            FutureBuilder<List<Machine>>(
              future: MachineService.loadMachines(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      "Hata: ${snapshot.error}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                final machines = snapshot.data!;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // -------- ANLIK ÇALIŞAN MAKİNELER --------
                    _sectionTitle("Anlık Çalışan Makineler"),

                    SizedBox(
                      height: 180,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: machines.length,
                        itemBuilder: (context, index) {
                          final machine = machines[index];

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      MachineDetailPage(machine: machine),
                                ),
                              );
                            },
                            child: _liveMachineCard(machine),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 30),

                    // -------- TÜM MAKİNELER --------
                    _sectionTitle("Tüm Makineler"),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: machines.map((machine) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      MachineDetailPage(machine: machine),
                                ),
                              );
                            },
                            child: _machineCard(machine),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 50),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ================= LIVE MACHINE CARD =================
  Widget _liveMachineCard(Machine machine) {
    final Color statusColor =
        machine.status == "Normal" ? Colors.green : Colors.orange;

    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 40, color: statusColor),
          const SizedBox(height: 12),
          Text(
            machine.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            machine.status,
            style: TextStyle(
              fontSize: 14,
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ================= MACHINE LIST CARD =================
  Widget _machineCard(Machine machine) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: const Icon(Icons.build, size: 36, color: Colors.blue),
        title: Text(
          machine.name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        subtitle: Text("Durum: ${machine.status}"),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
      ),
    );
  }
}
