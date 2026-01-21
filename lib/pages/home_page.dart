import 'package:flutter/material.dart';
import 'package:kestirimci_bakim/layout/main_layout.dart';
import 'package:kestirimci_bakim/models/machine.dart';
import 'package:kestirimci_bakim/pages/machine_detail_page.dart';
import 'package:kestirimci_bakim/services/machine_service.dart';
import 'package:kestirimci_bakim/shapes/oval_bottom_clipper.dart';
import 'package:kestirimci_bakim/widgets/machine_card.dart';
import 'package:kestirimci_bakim/widgets/warning_card.dart';
import 'package:kestirimci_bakim/data/warning_data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // =====================================================
          // HEADER
          // =====================================================
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: ClipPath(
                clipper: OvalBottomClipper(),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF6E31), Color(0xFF0099FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.only(left: 20, bottom: 60),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        "Kestirimci Bakım Paneli\nHoşgeldiniz!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // =====================================================
          // ANLIK ÇALIŞAN MAKİNELER BAŞLIK
          // =====================================================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Anlık Çalışan Makineler",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      MainLayout.goToTab(1);

/*0 → Panel (Home)
1 → Makineler
2 → Bakımlar
3 → Profil
*/
                    },
                    child: Row(
                      children: const [
                        Text(
                          "Tümünü Göster",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // =====================================================
          // ANLIK ÇALIŞAN MAKİNELER (JSON)
          // =====================================================
          SliverToBoxAdapter(
            child: FutureBuilder<List<Machine>>(
              future: MachineService.loadMachines(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "Hata: ${snapshot.error}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                final machines = snapshot.data!
                    .take(2)
                    .toList(); // max 2 makine

                return Column(
                  children: machines.map((machine) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                MachineDetailPage(machine: machine),
                          ),
                        );
                      },
                      child: MachineCard(machine: machine),
                    );
                  }).toList(),
                );
              },
            ),
          ),

          // =====================================================
          // UYARILAR BAŞLIK
          // =====================================================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                "Uyarılar",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // =====================================================
          // UYARILAR LİSTESİ
          // =====================================================
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final warning = warnings[index];

                return FutureBuilder<List<Machine>>(
                  future: MachineService.loadMachines(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const SizedBox.shrink();
                    }

                    final machine = snapshot.data!
                        .firstWhere(
                          (m) => m.id == warning.machineId,
                          orElse: () => snapshot.data!.first,
                        );

                    return WarningCard(
                      warning: warning,
                      machineName: machine.name,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                MachineDetailPage(machine: machine),
                          ),
                        );
                      },
                    );
                  },
                );
              },
              childCount: warnings.length,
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
