import 'package:flutter/material.dart';
import 'package:kestirimci_bakim/models/machine.dart';
import 'machine_metric_card.dart';
class MachineMetricsGrid extends StatelessWidget {
  final Machine machine;

  const MachineMetricsGrid({
    super.key,
    required this.machine,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      sliver: SliverGrid(
        delegate: SliverChildListDelegate(
          [
            MachineMetricCard(
              icon: Icons.speed,
              title: "RPM",
              value: machine.speed.toString(),
            ),
            MachineMetricCard(
              icon: Icons.thermostat,
              title: "Sıcaklık",
              value: "${machine.temp.toStringAsFixed(1)} °C",
            ),
            MachineMetricCard(
              icon: Icons.flash_on,
              title: "Spindle Yükü",
              value: "%${machine.spindleLoad}",
            ),
            MachineMetricCard(
              icon: Icons.graphic_eq,
              title: "Vibrasyon",
              value: "${machine.vibration} mm/s",
            ),
          ],
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.1,
        ),
      ),
    );
  }
}
