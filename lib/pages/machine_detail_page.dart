import 'package:flutter/material.dart';
import '../models/machine.dart';
import '../widgets/app_header.dart';
import '../widgets/machine_metrics_grid.dart';
import '../widgets/machine_graph_card.dart';

class MachineDetailPage extends StatelessWidget {
  final Machine machine;

  const MachineDetailPage({super.key, required this.machine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      body: CustomScrollView(
        slivers: [
          // =====================================================
          // HEADER
          // =====================================================
          AppHeader(
            title: machine.name,
            actionButton: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),

          // =====================================================
          // MACHINE IMAGE + INFO CARD
          // =====================================================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Image.asset(
                        "libcore\themeimage.png",
                        height: 160,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Seri No: ${machine.id}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Marka / Model: Hyung CNC 450",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // =====================================================
          // METRICS GRID
          // =====================================================
SliverPadding(
  padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
  sliver: MachineMetricsGrid(machine: machine),
),
          // =====================================================
          // GRAPH SECTION
          // =====================================================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Geçmiş Performans",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  MachineGraphCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
