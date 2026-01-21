import 'package:flutter/material.dart';
import 'package:kestirimci_bakim/models/machine.dart';
import 'package:kestirimci_bakim/pages/maintenance_detail_page.dart';
import 'package:kestirimci_bakim/services/machine_service.dart';
import 'package:kestirimci_bakim/shapes/oval_bottom_clipper.dart';
import 'package:kestirimci_bakim/widgets/machine_card.dart';

class MaintenancePage extends StatelessWidget {
  const MaintenancePage({super.key});

  @override
  Widget build(BuildContext context) {
    const double headerHeight = 260;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      body: CustomScrollView(
        slivers: [
          // =====================================================
          // HEADER
          // =====================================================
          SliverToBoxAdapter(
            child: SizedBox(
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

                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 60),
                      child: Text(
                        "Bakımlar",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    right: 16,
                    top: 40,
                    child: Column(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.add_circle_outline),
                          iconSize: 30,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Yeni Bakım Ekle",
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
          ),

          // =====================================================
          // MAKİNE LİSTESİ (JSON)
          // =====================================================
          SliverToBoxAdapter(
            child: FutureBuilder<List<Machine>>(
              future: MachineService.loadMachines(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(child: CircularProgressIndicator()),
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

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: machines.length,
                  itemBuilder: (context, index) {
                    final machine = machines[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MaintenanceDetailPage(machine: machine),
                            ),
                          );
                        },
                        child: MachineCard(machine: machine),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
      ),
    );
  }
}
